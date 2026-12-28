//! Sky Trees tool progression and repair: zero-tick leveling (speed + durability savings),
//! Moss auto-repair over time/use, and crouch-offhand quick material repair.
//! Scoped to sky_trees crooks and hammers only, so vanilla and mod tools pay nothing.
use mod_api::{
    Compound, DamageItemEvent, Flow, Hand, HostSide, InteractionResult, ItemKey, ItemPart,
    ItemStack, PlayerBreakSpeedEvent, PlayerRef, Registrar, ServerHost, SoundSource, Tag, Text,
    UseItemEvent,
};
use std::sync::OnceLock;

const MAX_LEVEL: u32 = 10;
const SPEED_PCT_PER_LEVEL: u32 = 12;
const AUTO_REPAIR_EVERY_BREAKS: u32 = 8;

/// Each tool's repair material(s). Wood crook accepts planks or sticks.
const TOOL_REPAIR: [(&str, &[&str]); 6] = [
    (
        "sky_trees:crook",
        &[
            "minecraft:stick",
            "minecraft:oak_planks",
            "minecraft:spruce_planks",
            "minecraft:birch_planks",
            "minecraft:jungle_planks",
            "minecraft:acacia_planks",
            "minecraft:dark_oak_planks",
            "minecraft:mangrove_planks",
            "minecraft:cherry_planks",
            "minecraft:bamboo_planks",
            "minecraft:crimson_planks",
            "minecraft:warped_planks",
        ],
    ),
    ("sky_trees:iron_crook", &["minecraft:iron_ingot"]),
    ("sky_trees:diamond_crook", &["minecraft:diamond"]),
    ("sky_trees:stone_hammer", &["minecraft:cobblestone"]),
    ("sky_trees:iron_hammer", &["minecraft:iron_ingot"]),
    ("sky_trees:diamond_hammer", &["minecraft:diamond"]),
];

static TOOL_KEYS: OnceLock<Vec<(ItemKey, &'static [&'static str])>> = OnceLock::new();

pub fn register(registrar: &mut dyn Registrar) {
    let mut keys = Vec::with_capacity(TOOL_REPAIR.len());
    for (id, materials) in TOOL_REPAIR {
        let key = registrar.item_key(id);
        registrar.item_part(key, SkyTool { materials });
        keys.push((key, materials));
    }
    let _ = TOOL_KEYS.set(keys);
}

pub fn is_sky_tool(item: ItemKey) -> bool {
    TOOL_KEYS.get().is_some_and(|keys| keys.iter().any(|(k, _)| *k == item))
}

/// Cumulative XP needed to reach `level`. Level 0 is fresh; level 1 at 50, level 2 at 150, ...
pub fn xp_for_level(level: u32) -> u32 {
    level.saturating_mul(level.saturating_add(1)).saturating_mul(25)
}

pub fn level_for_xp(xp: u32) -> u32 {
    let mut level = 0;
    while level < MAX_LEVEL && xp >= xp_for_level(level + 1) {
        level += 1;
    }
    level
}

pub fn speed_multiplier(level: u32) -> f32 {
    1.0 + (level.min(MAX_LEVEL) * SPEED_PCT_PER_LEVEL) as f32 / 100.0
}

/// Durability save chance in percent: 6% per level, up to 60% at level 10.
pub fn save_chance_pct(level: u32) -> u32 {
    level.min(MAX_LEVEL) * 6
}

/// Quick material repair restores 35% of max durability (at least 1).
pub fn repair_amount(max_damage: u32) -> u32 {
    ((max_damage as f32) * 0.35).ceil().max(1.0) as u32
}

/// Passive Moss auto-repair points restored when triggered.
pub fn auto_repair_points(level: u32) -> u32 {
    1 + level.min(MAX_LEVEL) / 3
}

fn read_xp(stack: &ItemStack) -> u32 {
    let Some(components) = stack.components() else { return 0 };
    let nbt = components.as_nbt();
    let Some(Tag::Compound(data)) = nbt.get(&"minecraft:custom_data".into()) else { return 0 };
    match data.get(&"sky_xp".into()) {
        Some(Tag::Int(v)) => (*v).max(0) as u32,
        _ => 0,
    }
}

fn lore_line(xp: u32) -> String {
    let level = level_for_xp(xp);
    let speed = level * SPEED_PCT_PER_LEVEL;
    let save = save_chance_pct(level);
    if level >= MAX_LEVEL {
        format!("Level {level} (MAX) · {xp} XP · +{speed}% speed · {save}% unbreaking")
    } else {
        let next = xp_for_level(level + 1);
        format!("Level {level} · {xp}/{next} XP · +{speed}% speed · {save}% unbreaking")
    }
}

fn xp_lore(xp: u32) -> Tag {
    Tag::compound([
        ("text", Tag::String(lore_line(xp).as_str().into())),
        ("color", Tag::String("aqua".into())),
        ("italic", Tag::Byte(0)),
    ])
}

fn with_xp(stack: &ItemStack, xp: u32) -> ItemStack {
    let mut next = stack.clone();
    let mut data = stack
        .components()
        .and_then(|c| match c.as_nbt().get(&"minecraft:custom_data".into()) {
            Some(Tag::Compound(existing)) => Some(existing.clone()),
            _ => None,
        })
        .unwrap_or_default();
    data.insert("sky_xp".into(), Tag::Int(xp as i32));
    let mut lore = match stack.components().and_then(|c| c.as_nbt().get(&"minecraft:lore".into())) {
        Some(Tag::List(lines)) => lines.clone(),
        _ => Vec::new(),
    };
    if lore.last() == Some(&xp_lore(read_xp(stack))) {
        lore.pop();
    }
    lore.push(xp_lore(xp));
    let mut patch = Compound::new();
    patch.insert("minecraft:custom_data".into(), Tag::Compound(data));
    patch.insert("minecraft:lore".into(), Tag::List(lore));
    let _ = next.apply_components(&patch);
    next
}

fn max_damage(stack: &ItemStack) -> u32 {
    stack
        .components()
        .and_then(|c| match c.as_nbt().get(&"minecraft:max_damage".into()) {
            Some(Tag::Int(v)) if *v > 0 => Some(*v as u32),
            _ => None,
        })
        .unwrap_or(250)
}

/// Apply Moss auto-repair when crouching with a damaged sky tool.
pub fn maybe_auto_repair(host: &mut dyn ServerHost, player_id: u128) {
    let Some(player) = host.player(player_id) else { return };
    let Some(living) = host.living(player.entity()) else { return };
    let Some(stack) = living.hand_item(&*host, Hand::Main) else { return };
    if !is_sky_tool(stack.item()) {
        return;
    }
    let damage = stack.damage();
    if damage == 0 {
        return;
    }
    let level = level_for_xp(read_xp(&stack));
    if level == 0 {
        return;
    }
    let restored = auto_repair_points(level);
    let mut updated = stack.clone();
    updated.set_damage(damage.saturating_sub(restored));
    let _ = living.set_hand_item(host, Hand::Main, Some(updated));
}

/// Boost break speed based on the held sky tool's level.
pub fn apply_break_speed(host: HostSide, event: &mut PlayerBreakSpeedEvent) {
    let HostSide::Server(host) = host else { return };
    let Some(player) = host.players().acting_player() else { return };
    let Some(living) = host.living(player.entity()) else { return };
    let Some(stack) = living.hand_item(&*host, Hand::Main) else { return };
    if !is_sky_tool(stack.item()) {
        return;
    }
    let level = level_for_xp(read_xp(&stack));
    if level > 0 {
        event.new_speed *= speed_multiplier(level);
    }
}

/// Add XP to the player's held sky tool after breaking a block.
pub fn reward_break(host: &mut dyn ServerHost, player: PlayerRef) {
    let Some(living) = host.living(player.entity()) else { return };
    let Some(stack) = living.hand_item(&*host, Hand::Main) else { return };
    if !is_sky_tool(stack.item()) {
        return;
    }
    let old_xp = read_xp(&stack);
    let old_level = level_for_xp(old_xp);
    let new_xp = old_xp.saturating_add(1);
    let new_level = level_for_xp(new_xp);
    let mut damage = stack.damage();
    if damage > 0 && new_xp.is_multiple_of(AUTO_REPAIR_EVERY_BREAKS) {
        damage = damage.saturating_sub(auto_repair_points(new_level));
    }
    let mut updated = with_xp(&stack, new_xp);
    updated.set_damage(damage);
    let _ = living.set_hand_item(host, Hand::Main, Some(updated));
    if new_level > old_level {
        let msg = format!(
            "Tool reached level {new_level}! (+{}% speed, {}% unbreaking)",
            new_level * SPEED_PCT_PER_LEVEL,
            save_chance_pct(new_level)
        );
        let _ = player.action_bar(host, Text::literal(&msg));
        if let (Some(level), Some(pos)) = (player.level(&*host), player.entity().position(&*host)) {
            level.play_sound(host, "minecraft:entity.player.levelup", pos, SoundSource::Players, 0.7, 1.2);
        }
    }
}

struct SkyTool {
    materials: &'static [&'static str],
}

#[mod_api::horizon_part]
impl ItemPart for SkyTool {
    fn damage_item(&self, _host: &mut dyn ServerHost, event: &mut DamageItemEvent<'_>) -> Flow {
        let xp = read_xp(event.stack);
        let chance = save_chance_pct(level_for_xp(xp));
        if chance == 0 {
            return Flow::Continue;
        }
        let roll = (xp.wrapping_mul(37)) % 100;
        if roll < chance {
            event.amount = 0;
            return Flow::Cancel;
        }
        Flow::Continue
    }

    fn use_item(&self, host: HostSide, event: &mut UseItemEvent<'_>) -> Option<InteractionResult> {
        let HostSide::Server(host) = host else { return None };
        if event.hand != Hand::Main {
            return None;
        }
        let player = host.player(event.player)?;
        if !player.entity().is_crouching(&*host).unwrap_or(false) {
            return None;
        }
        let living = host.living(player.entity())?;
        let tool = living.hand_item(&*host, Hand::Main)?;
        let damage = tool.damage();
        if damage == 0 {
            return None;
        }
        let offhand = living.hand_item(&*host, Hand::Off)?;
        let off_id = offhand.item().id(&*host);
        if !self.materials.contains(&off_id.as_ref()) {
            return None;
        }
        let max = max_damage(&tool);
        let heal = repair_amount(max).min(damage);
        let mut repaired = tool.clone();
        repaired.set_damage(damage - heal);
        if !living.set_hand_item(host, Hand::Main, Some(repaired)).ok()? {
            return None;
        }
        let _ = living.set_hand_item(host, Hand::Off, offhand.shrink(1));
        let _ = player.action_bar(host, Text::literal(&format!("Repaired tool (+{heal})")));
        if let (Some(level), Some(pos)) = (player.level(&*host), player.entity().position(&*host)) {
            level.play_sound(host, "minecraft:block.anvil.use", pos, SoundSource::Players, 0.5, 1.3);
        }
        Some(InteractionResult::SuccessServer)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn levels_scale_and_cap_cleanly() {
        assert_eq!(level_for_xp(0), 0);
        assert_eq!(level_for_xp(49), 0);
        assert_eq!(level_for_xp(50), 1);
        assert_eq!(level_for_xp(150), 2);
        assert_eq!(level_for_xp(999_999), MAX_LEVEL);
        assert!((speed_multiplier(10) - 2.2).abs() < 1e-5);
        assert_eq!(save_chance_pct(10), 60);
        assert_eq!(auto_repair_points(0), 1);
        assert_eq!(auto_repair_points(9), 4);
        assert_eq!(repair_amount(250), 88);
        assert_eq!(lore_line(0), "Level 0 · 0/50 XP · +0% speed · 0% unbreaking");
        assert_eq!(lore_line(999_999), "Level 10 (MAX) · 999999 XP · +120% speed · 60% unbreaking");
    }
}
