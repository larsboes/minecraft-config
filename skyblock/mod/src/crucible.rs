//! The Crucible melts stone to lava over something hot. A random tick says when, and the next server tick melts, because
//! a random tick cannot reach a slot. The slot and the tank are what counts. The block state only shows them.
use super::*;
use mod_api::{ClientHost, FLUIDS, FluidKey, FluidResource, FluidStack, ModFluidTanks, Text, UseItemOnBlockEvent, UsePhase, fluid_util};

const CRUCIBLE: &str = "sky_trees:crucible";
const LAVA: &str = "minecraft:lava";
const BUCKET: u32 = 1000;

struct Keys {
    block: BlockKey,
    lava: FluidKey,
    melts: Vec<ItemKey>,
    buckets: [ItemKey; 3],
}
static KEYS: OnceLock<Keys> = OnceLock::new();

/// The crucibles that a random tick reached since the last server tick.
static DUE: Mutex<Vec<(LevelDimension, [i32; 3])>> = Mutex::new(Vec::new());

pub fn register(registrar: &mut dyn Registrar) {
    let block = registrar.block_key(CRUCIBLE);
    let kind = registrar.block_entity_type(CRUCIBLE).blocks(&[CRUCIBLE]).build();
    // Also attaches the part to the block.
    let _ = registrar.block_entity_part(&kind, Crucible);
    // Every face takes stone and gives lava. No face gives the stone back.
    let container = ModContainer { slots: 1, faces: std::array::from_fn(|_| vec![0]), inputs: vec![0], ..Default::default() };
    registrar.block_container(&block, container);
    let mut tanks = ModFluidTanks::default();
    tanks.tanks = vec![(CRUCIBLE_BUCKETS * BUCKET) as i32];
    tanks.faces = std::array::from_fn(|_| vec![0]);
    tanks.inputs = vec![0];
    tanks.outputs = vec![0];
    tanks.filters = vec![vec![LAVA.into()]];
    registrar.block_fluids(&block, tanks);
    let melts = MELTS.iter().map(|id| registrar.item_key(id)).collect();
    let buckets = ["minecraft:bucket", "minecraft:lava_bucket", "minecraft:water_bucket"].map(|id| registrar.item_key(id));
    let _ = KEYS.set(Keys { block, lava: registrar.fluid_key(LAVA), melts, buckets });
}

pub fn forget() {
    DUE.lock().unwrap().clear();
}

/// The server answers clicks with these. The client has to know, or it shows the held block placed for a moment.
pub fn predict(host: &dyn ClientHost, event: &UseItemOnBlockEvent<'_>) -> bool {
    let Some(keys) = KEYS.get() else { return false };
    event.phase == UsePhase::Block
        && event.click.hand == Hand::Main
        && event.click.stack.is_some_and(|stack| keys.melts.contains(&stack.item()) || keys.buckets.contains(&stack.item()))
        && host.level(host.dimension()).and_then(|level| level.block(host, event.click.pos)) == Some(keys.block)
}

/// Melts in every crucible that is due.
pub fn melt(host: &mut dyn ServerHost) {
    let due = std::mem::take(&mut *DUE.lock().unwrap());
    for (dimension, pos) in due {
        if let Some(level) = host.level(dimension.key().id()) {
            let _ = Held { level, pos }.melt(host);
        }
    }
}

struct Held {
    level: LevelRef,
    pos: [i32; 3],
}

impl Held {
    fn stone(&self, host: &mut dyn ServerHost) -> Option<ItemStack> {
        host.block_entity(self.level, self.pos)?.item_slot(&*host, 0).ok().flatten()
    }

    /// In millibuckets.
    fn lava(&self, host: &mut dyn ServerHost) -> u32 {
        self.level.capability(host, &FLUIDS, self.pos, None).map_or(0, |tank| tank.amount(host, 0))
    }

    /// How many stones the block below melts at a time.
    fn heat(&self, host: &dyn ServerHost) -> u32 {
        let [x, y, z] = self.pos;
        let Some(below) = self.level.block_state(host, [x, y - 1, z]) else { return 0 };
        let id = below.block().id(host);
        let out = below.property(&host.block_states(), "lit").ok().flatten() == Some("false");
        HEAT.iter().find(|(block, _)| *block == id && !out).map_or(0, |(_, heat)| *heat)
    }

    fn melt(&self, host: &mut dyn ServerHost) -> Option<()> {
        let keys = KEYS.get()?;
        let entity = host.block_entity(self.level, self.pos)?;
        let stone = self.stone(host).filter(|stone| keys.melts.contains(&stone.item()))?;
        let each = BUCKET / STONES;
        let room = (CRUCIBLE_BUCKETS * BUCKET).saturating_sub(self.lava(host)) / each;
        let melts = self.heat(&*host).min(stone.count()).min(room);
        if melts == 0 {
            return None;
        }
        let tank = self.level.capability(host, &FLUIDS, self.pos, None)?;
        let lava = FluidResource::of(&FluidStack::new(keys.lava, 1));
        let left = ItemResource::of(&stone).to_stack(stone.count() - melts);
        let done = host.transaction(|host, tx| {
            let filled = tank.insert(host, tx, 0, &lava, melts * each) == melts * each;
            if filled && matches!(entity.set_item_slot(host, tx, 0, left), Ok(true)) { Ok(()) } else { Err(()) }
        });
        let _ = entity.set_changed(host);
        self.show(host);
        done.ok()
    }

    /// The block state follows what is inside. It only gets random ticks while there is stone.
    fn show(&self, host: &mut dyn ServerHost) {
        let Some(keys) = KEYS.get() else { return };
        let Some(state) = self.level.block_state(&*host, self.pos).filter(|state| state.block() == keys.block) else { return };
        let stone = if self.stone(host).is_some() { "1" } else { "0" };
        let lava = self.lava(host).div_ceil(BUCKET).min(CRUCIBLE_BUCKETS).to_string();
        let states = host.block_states();
        let next = state.with(&states, "stone", stone).and_then(|state| state.with(&states, "lava", &lava));
        if let Some(next) = next.ok().filter(|next| *next != state) {
            let _ = self.level.set_block(host, self.pos, next, BlockUpdateFlags::CLIENTS);
        }
    }

    /// As much of the held stone as fits.
    fn fill(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let stack = click.stack?;
        let player = host.player(click.player)?;
        let entity = host.block_entity(self.level, self.pos)?;
        let inside = self.stone(host);
        let have = match &inside {
            Some(stone) if stone.item() != stack.item() => return tell(host, click, "Another kind of stone is in it"),
            stone => stone.as_ref().map_or(0, ItemStack::count),
        };
        let limit = host.max_stack_size(stack.item()).unwrap_or(64);
        let moved = stack.count().min(limit.saturating_sub(have));
        if moved == 0 {
            return self.report(host, click);
        }
        let full = ItemResource::of(stack).to_stack(have + moved);
        host.transaction(|host, tx| if matches!(entity.set_item_slot(host, tx, 0, full), Ok(true)) { Ok(()) } else { Err(()) }).ok()?;
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !matches!(hand.set_hand_item(host, click.hand, stack.clone().shrink(moved)), Ok(true)) {
                let _ = host.transaction(|host, tx| entity.set_item_slot(host, tx, 0, inside).map_err(|_| ()));
                return None;
            }
        }
        let _ = entity.set_changed(host);
        let at = self.pos.map(|c| f64::from(c) + 0.5);
        self.level.play_sound(host, "minecraft:block.stone.place", at, SoundSource::Blocks, 0.8, 1.0);
        self.show(host);
        self.report(host, click)
    }

    /// Fills the held bucket, or empties it.
    fn bucket(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>, fill: bool) -> Option<InteractionResult> {
        let keys = KEYS.get()?;
        let stack = click.stack?;
        let player = host.player(click.player)?;
        let [empty, full, _] = keys.buckets;
        let tank = self.level.capability(host, &FLUIDS, self.pos, None)?;
        let lava = FluidResource::of(&FluidStack::new(keys.lava, 1));
        let swapped = ItemStack::new(if fill { full } else { empty }, 1);
        let endless = player.has_infinite_materials(&*host) == Some(true);
        let hand = host.living(player.entity())?;
        // The last bucket is swapped in the hand. From a stack, the changed one lands at the player.
        let last = stack.count() == 1;
        let moved = host.transaction(|host, tx| {
            let moved = if fill { tank.extract(host, tx, 0, &lava, BUCKET) } else { tank.insert(host, tx, 0, &lava, BUCKET) };
            if moved == BUCKET { Ok(()) } else { Err(()) }
        });
        moved.ok()?;
        if !endless {
            let next = if last { swapped.clone() } else { stack.clone().shrink(1) };
            if !matches!(hand.set_hand_item(host, click.hand, next), Ok(true)) {
                let _ = host.transaction(|host, tx| {
                    let back = if fill { tank.insert(host, tx, 0, &lava, BUCKET) } else { tank.extract(host, tx, 0, &lava, BUCKET) };
                    if back == BUCKET { Ok(()) } else { Err(()) }
                });
                return None;
            }
        }
        if let Some(swapped) = swapped.filter(|_| !last && !endless) {
            let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
            let _ = self.level.pop_resource(host, feet, swapped);
        }
        let sound = if fill { "minecraft:item.bucket.fill_lava" } else { "minecraft:item.bucket.empty_lava" };
        let at = self.pos.map(|c| f64::from(c) + 0.5);
        self.level.play_sound(host, sound, at, SoundSource::Blocks, 1.0, 1.0);
        self.show(host);
        self.report(host, click)
    }

    /// Says what is inside and what is missing.
    fn report(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let lava = f64::from(self.lava(host)) / f64::from(BUCKET);
        let stone = self.stone(host).map_or(0, |stone| stone.count());
        let heat = match self.heat(&*host) {
            0 => "Cold: put a torch, a campfire, fire, magma or lava below".to_owned(),
            heat => format!("Heat {heat}"),
        };
        tell(host, click, &format!("{lava} of {CRUCIBLE_BUCKETS} buckets of lava, {stone} stone. {heat}"))
    }
}

fn tell(host: &mut dyn ServerHost, click: &BlockClick<'_>, line: &str) -> Option<InteractionResult> {
    let _ = host.player(click.player)?.action_bar(host, Text::literal(line));
    Some(InteractionResult::SuccessServer)
}

struct Crucible;

#[mod_api::horizon_part]
impl BlockPart for Crucible {
    fn random_tick(&self, _: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        DUE.lock().unwrap().push((event.dimension, [event.pos.x, event.pos.y, event.pos.z]));
        Flow::Continue
    }

    fn use_item_on(&self, host: &mut dyn ServerHost, event: &mut UseItemOnEvent<'_>) -> Option<InteractionResult> {
        let click = event.click;
        let level = host.level(click.dimension.key().id())?;
        let held = Held { level, pos: click.pos };
        if KEYS.get()?.melts.contains(&click.stack?.item()) {
            return held.fill(host, click);
        }
        let player = host.player(click.player)?;
        let level = player.level(&*host)?;
        let side = Direction::ALL.into_iter().find(|side| side.normal() == click.hit.face);
        if fluid_util::interact_with_fluid_handler(host, player, click.hand, level, click.pos, side) {
            held.show(host);
            return Some(InteractionResult::SuccessServer);
        }
        // The helper above serves other mods' containers. It refuses the game's own buckets to a wasm mod.
        let [empty, full, water] = KEYS.get()?.buckets;
        let item = click.stack?.item();
        if item == empty || item == full {
            // A bucket that does not fit must not pour out beside the crucible.
            return held.bucket(host, click, item == empty).or_else(|| held.report(host, click));
        }
        if item == water { held.report(host, click) } else { None }
    }

    fn use_without_item(&self, host: &mut dyn ServerHost, event: &mut UseWithoutItemEvent<'_>) -> Option<InteractionResult> {
        let level = host.level(event.click.dimension.key().id())?;
        Held { level, pos: event.click.pos }.report(host, event.click)
    }

    /// A hopper or a pipe moved something. What does not melt comes out at the top, so it cannot block the slot.
    fn contents_changed(&self, host: &mut dyn ServerHost, event: &mut ContentsChangedEvent) {
        let held = Held { level: event.level, pos: [event.pos.x, event.pos.y, event.pos.z] };
        let wrong = held.stone(host).filter(|stone| KEYS.get().is_some_and(|keys| !keys.melts.contains(&stone.item())));
        if let Some(wrong) = wrong
            && let Some(entity) = host.block_entity(held.level, held.pos)
            && host.transaction(|host, tx| if matches!(entity.set_item_slot(host, tx, 0, None), Ok(true)) { Ok(()) } else { Err(()) }).is_ok()
        {
            let [x, y, z] = held.pos;
            let _ = held.level.pop_resource(host, [x, y + 1, z], wrong);
        }
        held.show(host);
    }
}

#[mod_api::horizon_part]
impl BlockEntityPart for Crucible {}
