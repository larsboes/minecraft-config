//! Sack UI: the sacks datapack on a screen in Horizon's settings style. A sidebar of groups with
//! a search field, rows with the count on the right, a strip that explains the row under the
//! mouse, and shortcuts above the groups. Right-clicking the sack opens it (or the "Open sack" key, V).
//!
//! The datapack stays the owner of everything stored. The server half of this mod reads the
//! player's scores and sets the same trigger scores the dialogs set (sack.menu, sack.withdraw),
//! with the tag `sacks.quiet` so the datapack shows no dialog. The datapack's own tick does the
//! work: a call into a mod may take about 100 ms, and an import scans thousands of blocks. The
//! client half draws. The item table comes from the datapack generator, so both read one list.
use mod_api::{
    ClientHost, ClientModifiers, ClientPickEvent, ClientTickPreEvent, CrosshairTarget, Flow, GameMode, Hooks, KeyConflictContext,
    KeyRegistration, PayloadCodec, PayloadId, PlayerLoggedInEvent, PlayerRef, Registrar, RegistrationContext,
    ScreenCharTypedPreEvent, ScreenKeyPressedPreEvent, ScreenMouseButtonPressedPreEvent,
    ScreenMouseScrolledPreEvent, ScreenRenderPostEvent, ServerHost, ServerTickEvent,
    ServerTickPhase, ToClient, ToServer, VarInt,
};
use std::collections::VecDeque;
use std::sync::{Mutex, OnceLock};

mod table {
    include!("table.generated.rs");
}
use table::{ENTRIES, GROUPS};

/// The mod's id, which names its screen and its key.
const ID: &str = "sack_ui";
const OPEN_MAPPING: &str = "open";

// ------------------------------------------------------------------ wire --

/// Client to server: an action, then the state comes back.
#[derive(PayloadCodec, Clone, Copy)]
struct Act {
    kind: VarInt,
    arg: VarInt,
}

/// Act kinds. `arg` is the sack.withdraw code, the action's index, or the setting's value.
const ACT_HELLO: i32 = 0;
const ACT_REFRESH: i32 = 1;
const ACT_WITHDRAW: i32 = 2;
const ACT_RUN: i32 = 3;
const ACT_TIMBER: i32 = 4;
const ACT_MAGNET_OFF: i32 = 5;
/// `arg` is a sack.menu code: GEAR_BASE + 1 + n takes Gear item n, LOADOUT_BASE + k picks set k.
const ACT_MENU: i32 = 6;
const ACT_AUTO_OFF: i32 = 7;
/// `arg` is an entry index: the player middle-clicked that block without carrying it.
const ACT_PICK: i32 = 8;
/// The sack.withdraw offset of the largest take (`WITHDRAW_AMOUNTS` in the sacks manifest).
const TAKE_MOST: i32 = 3;

/// The datapack's sack.menu codes (`MENU` in `datapacks/packs/sacks/generate.ts`).
const GEAR_BASE: i32 = 1000;
const LOADOUT_BASE: i32 = 70;
const LOADOUTS: usize = 4;
/// Gear items the screen lists; the rest stay in storage until some are taken out.
const MAX_GEAR: usize = 200;

const STORE_ALL: usize = 0;

/// Sidebar actions: label, the datapack's sack.menu code (`MENU` in its generator), what the
/// strip says.
const ACTIONS: &[(&str, i32, &str)] = &[
    ("Store all", 3, "Stores inventory items and can take hotbar materials."),
    ("Import chests", 9, "Empties chests, barrels and trapped chests within 8 blocks into the sack."),
    ("Import boxes", 5, "Empties your shulker boxes and ender chest into the sack and stores the boxes."),
];

#[derive(PayloadCodec)]
struct Count {
    entry: VarInt,
    count: VarInt,
}

/// An item in Gear: it keeps its own data, so it is not a count.
#[derive(PayloadCodec, Clone)]
struct GearItem {
    id: String,
    /// Its custom name, or empty.
    name: String,
    count: VarInt,
    enchanted: VarInt,
}

/// A hotbar set: item ids by slot, empty for an empty slot.
#[derive(PayloadCodec, Clone)]
struct Loadout {
    slots: Vec<String>,
}

// Nonnegative scopes are group indices. A single score uses the index after the groups.
const OPEN: i32 = -1;
const ALL: i32 = -2;
const SEARCH: i32 = -3;
const GEAR: i32 = -4;
const HOTBAR: i32 = -5;
const SETTINGS: i32 = -6;
const SINGLE: i32 = GROUPS.len() as i32;

/// Acts no state reply follows.
fn silent(a: Act) -> bool {
    matches!(a.kind.0, ACT_HELLO | ACT_PICK)
}

/// The entry of the item a block's pick gives: its own, or that of its standing form.
/// Crops and other blocks without an item of their own have no entry, so they pick nothing.
fn pick_entry(block: &str) -> Option<usize> {
    let block = block.trim_start_matches("minecraft:");
    let item = match block {
        "redstone_wire" => "redstone".to_owned(),
        _ => block.replace("_wall_", "_").trim_start_matches("wall_").to_owned(),
    };
    [block, &item].into_iter().find_map(|id| ENTRIES.iter().position(|e| e.1 == id))
}

/// A block asked from the sack: its entry and the ticks left to wait for it.
static PICK: Mutex<Option<(usize, u32)>> = Mutex::new(None);
const PICK_TICKS: u32 = 40;

fn carries(host: &dyn ClientHost, entry: usize) -> bool {
    host.local_inventory().is_some_and(|slots| {
        slots.iter().take(36).flatten().any(|s| {
            s.item().id(host).trim_start_matches("minecraft:") == ENTRIES[entry].1
        })
    })
}

fn read_scope(a: Act) -> i32 {
    let arg = a.arg.0;
    match a.kind.0 {
        ACT_REFRESH if (SETTINGS..=SEARCH).contains(&arg) || (0..SINGLE).contains(&arg) => arg,
        ACT_WITHDRAW if (1..=ENTRIES.len() as i32).contains(&(arg / 10)) => SINGLE + arg / 10 - 1,
        ACT_MENU if arg > GEAR_BASE => GEAR,
        ACT_MENU => HOTBAR,
        ACT_RUN => ALL,
        _ => SETTINGS,
    }
}

fn includes(scope: i32, index: usize) -> bool {
    match scope {
        ALL | SEARCH => true,
        s if s >= SINGLE => (s - SINGLE) as usize == index,
        group => ENTRIES[index].3 as i32 == group,
    }
}

/// A reply replaces only the requested section. A missing count there means zero.
#[derive(PayloadCodec)]
struct State {
    scope: VarInt,
    cap: VarInt,
    timber_mode: VarInt,
    /// 0 not bought, 1 on, 2 off.
    magnet: VarInt,
    /// 1: the sack collects nothing on pickup.
    auto_off: VarInt,
    counts: Vec<Count>,
    gear: Vec<GearItem>,
    /// The set that is in the hotbar now, 1-based.
    active: VarInt,
    loadouts: Vec<Loadout>,
}

static ACT: OnceLock<ToServer<Act>> = OnceLock::new();
static QUEUE: Mutex<VecDeque<(u128, Act)>> = Mutex::new(VecDeque::new());
static READS: Mutex<VecDeque<(u128, SackRead)>> = Mutex::new(VecDeque::new());
static STATE: OnceLock<ToClient<State>> = OnceLock::new();

// ---------------------------------------------------------------- server --

/// A UUID as commands take it (8-4-4-4-12 hex digits): the player as a target and score holder.
fn uuid_text(u: u128) -> String {
    let h = format!("{u:032x}");
    format!("{}-{}-{}-{}-{}", &h[0..8], &h[8..12], &h[12..16], &h[16..20], &h[20..])
}

/// SNBT as `data get` prints it, reduced to what the mod reads.
#[derive(Debug, PartialEq)]
enum Nbt {
    Compound(Vec<(String, Nbt)>),
    List(Vec<Nbt>),
    Str(String),
    /// A number or an unquoted word, with its suffix.
    Word(String),
}

impl Nbt {
    fn get(&self, key: &str) -> Option<&Nbt> {
        match self {
            Nbt::Compound(fields) => fields.iter().find(|(k, _)| k == key).map(|(_, v)| v),
            _ => None,
        }
    }
    fn text(&self) -> Option<&str> {
        match self {
            Nbt::Str(s) | Nbt::Word(s) => Some(s),
            _ => None,
        }
    }
    fn int(&self) -> Option<i32> {
        self.text()?.trim_end_matches(|c: char| c.is_ascii_alphabetic()).parse().ok()
    }
}

struct SnbtReader<'a> {
    s: &'a [u8],
    at: usize,
}

impl SnbtReader<'_> {
    fn skip_ws(&mut self) {
        while self.s.get(self.at).is_some_and(|c| c.is_ascii_whitespace()) {
            self.at += 1;
        }
    }
    fn eat(&mut self, c: u8) -> bool {
        self.skip_ws();
        let hit = self.s.get(self.at) == Some(&c);
        self.at += hit as usize;
        hit
    }
    fn string(&mut self) -> Option<String> {
        self.skip_ws();
        let quote = *self.s.get(self.at)?;
        if quote != b'"' && quote != b'\'' {
            let start = self.at;
            while self.s.get(self.at).is_some_and(|c| c.is_ascii_alphanumeric() || b"_-.+".contains(c)) {
                self.at += 1;
            }
            return (self.at > start).then(|| String::from_utf8_lossy(&self.s[start..self.at]).into_owned());
        }
        self.at += 1;
        let mut out = Vec::new();
        loop {
            let c = *self.s.get(self.at)?;
            self.at += 1;
            match c {
                b'\\' => {
                    out.push(*self.s.get(self.at)?);
                    self.at += 1;
                }
                c if c == quote => return Some(String::from_utf8_lossy(&out).into_owned()),
                c => out.push(c),
            }
        }
    }
    fn value(&mut self) -> Option<Nbt> {
        self.skip_ws();
        match *self.s.get(self.at)? {
            b'{' => {
                self.at += 1;
                let mut fields = Vec::new();
                if self.eat(b'}') {
                    return Some(Nbt::Compound(fields));
                }
                loop {
                    let key = self.string()?;
                    if !self.eat(b':') {
                        return None;
                    }
                    fields.push((key, self.value()?));
                    if self.eat(b'}') {
                        return Some(Nbt::Compound(fields));
                    }
                    if !self.eat(b',') {
                        return None;
                    }
                }
            }
            b'[' => {
                self.at += 1;
                // A typed array, [I; 1, 2]: the type letter is dropped.
                if self.s.get(self.at + 1) == Some(&b';') {
                    self.at += 2;
                }
                let mut items = Vec::new();
                if self.eat(b']') {
                    return Some(Nbt::List(items));
                }
                loop {
                    items.push(self.value()?);
                    if self.eat(b']') {
                        return Some(Nbt::List(items));
                    }
                    if !self.eat(b',') {
                        return None;
                    }
                }
            }
            b'"' | b'\'' => self.string().map(Nbt::Str),
            _ => self.string().map(Nbt::Word),
        }
    }
}

fn parse_snbt(s: &str) -> Option<Nbt> {
    SnbtReader { s: s.as_bytes(), at: 0 }.value()
}

/// The value in `data get` feedback: "Storage sacks:gear has the following contents: [...]".
fn data_get(host: &mut dyn mod_api::Commands, target: &str) -> Option<Nbt> {
    let out = host.run_command_with_output(&format!("data get {target}"));
    if !out.success {
        return None;
    }
    let line = out.feedback.join("");
    let rest = &line[line.find("has the following")?..];
    parse_snbt(&rest[rest.find(": ")? + 2..])
}

/// "minecraft:diamond_sword" to "diamond_sword"; ids of other namespaces stay whole.
fn short_id(id: &str) -> String {
    id.strip_prefix("minecraft:").unwrap_or(id).to_owned()
}

/// A custom name as text: a plain string, or the `text` of a component (with its `extra`).
fn name_text(n: &Nbt) -> String {
    match n {
        Nbt::Str(s) | Nbt::Word(s) => s.clone(),
        Nbt::Compound(_) => {
            let mut out = n.get("text").and_then(Nbt::text).unwrap_or("").to_owned();
            if let Some(Nbt::List(extra)) = n.get("extra") {
                out.extend(extra.iter().map(name_text));
            }
            out
        }
        Nbt::List(parts) => parts.iter().map(name_text).collect(),
    }
}

fn run(host: &mut dyn ServerHost, line: &str) -> bool {
    host.commands().run_command(line)
}

/// Runs `read` with command feedback on: `scoreboard players get` and `data get` print their
/// values only while the world sends it. The rule is set back in the same tick.
fn with_feedback<R>(host: &mut dyn mod_api::Commands, read: impl FnOnce(&mut dyn mod_api::Commands) -> R) -> R {
    let rule = host.run_command_with_output("gamerule send_command_feedback");
    let was_on = rule.feedback.iter().any(|l| l.contains("true"));
    if !was_on {
        host.run_command("gamerule send_command_feedback true");
    }
    let out = read(host);
    if !was_on {
        host.run_command("gamerule send_command_feedback false");
    }
    out
}

/// One score. Horizon keeps at most 256 lines of a command's output (`MAX_FEEDBACK_LINES`), so
/// `scoreboard players list` cannot carry a sack: each score is its own read.
fn score(host: &mut dyn mod_api::Commands, who: &str, objective: &str) -> Option<i32> {
    let out = host.run_command_with_output(&format!("scoreboard players get {who} {objective}"));
    let line = out.feedback.first().filter(|_| out.success)?;
    line.split(" has ").nth(1)?.split(' ').next()?.parse().ok()
}

// One server hook has a 100 ms deadline shared by all players. Gear takes up to five
// commands per slot. Reserve room for the loadouts on the last Gear tick.
const SCORES_PER_TICK: usize = 128;
const GEAR_PER_TICK: usize = 12;

struct SackRead {
    next: usize,
    pid: i32,
    state: State,
}

impl SackRead {
    fn new(scope: i32) -> Self {
        Self {
            next: 0,
            pid: 0,
            state: State {
                scope: VarInt(scope),
                cap: VarInt(0),
                timber_mode: VarInt(0),
                magnet: VarInt(0),
                auto_off: VarInt(0),
                counts: Vec::new(),
                gear: Vec::new(),
                active: VarInt(1),
                loadouts: Vec::new(),
            },
        }
    }

    /// The caller sends only a complete section. Never leave feedback enabled between batches.
    fn advance(&mut self, host: &mut dyn mod_api::Commands, who: &str) -> bool {
        with_feedback(host, |host| {
            let state = &mut self.state;
            if self.next == 0 {
                let mut get = |objective: &str| score(host, who, objective);
                state.magnet = VarInt(match (get("sack.u_magnet"), get("sack.magnet_off")) {
                    (Some(1), Some(1)) => 2,
                    (Some(1), _) => 1,
                    _ => 0,
                });
                state.cap = VarInt(get("sack.cap").unwrap_or(0));
                state.timber_mode = VarInt(get("timber.mode").unwrap_or(0));
                state.auto_off = VarInt((get("sack.auto_off") == Some(1)) as i32);
                self.pid = get("sack.pid").unwrap_or(0);
            }
            let scope = state.scope.0;
            match scope {
                SETTINGS => return true,
                HOTBAR => {
                    read_loadouts(host, who, self.pid, state);
                    return true;
                }
                GEAR => return read_gear(host, who, self.pid, state),
                _ => {}
            }
            if self.next == ENTRIES.len() {
                return read_gear(host, who, self.pid, state);
            }
            let mut budget = SCORES_PER_TICK;
            while self.next < ENTRIES.len() {
                let i = self.next;
                self.next += 1;
                if !includes(scope, i) { continue; }
                let id = ENTRIES[i].0;
                if let Some(n) = score(host, who, &format!("sack.{id}")).filter(|&n| n > 0) {
                    state.counts.push(Count { entry: VarInt(i as i32), count: VarInt(n) });
                }
                budget -= 1;
                if budget == 0 { break; }
            }
            scope != ALL && self.next == ENTRIES.len()
        })
    }
}

/// Read fields separately: a filled box can exceed the 4096-byte command output limit.
fn read_gear(host: &mut dyn mod_api::Commands, who: &str, pid: i32, state: &mut State) -> bool {
    let start = state.gear.len();
    for i in start..(start + GEAR_PER_TICK).min(MAX_GEAR) {
        let at = format!("storage sacks:gear p{pid}[{i}]");
        let Some(id) = data_get(host, &format!("{at}.id")).and_then(|n| n.text().map(short_id)) else {
            if state.scope.0 == ALL { read_loadouts(host, who, pid, state); }
            return true;
        };
        let enchanted = host.run_command(&format!("execute if data {at}.components.\"minecraft:enchantments\""))
            || host.run_command(&format!("execute if data {at}.components.\"minecraft:stored_enchantments\""));
        state.gear.push(GearItem {
            id,
            name: data_get(host, &format!("{at}.components.\"minecraft:custom_name\"")).map(|n| name_text(&n)).unwrap_or_default(),
            count: VarInt(data_get(host, &format!("{at}.count")).and_then(|n| n.int()).unwrap_or(1)),
            enchanted: VarInt(enchanted as i32),
        });
    }
    if state.gear.len() < MAX_GEAR {
        return false;
    }
    if state.scope.0 == ALL { read_loadouts(host, who, pid, state); }
    true
}

fn read_loadouts(host: &mut dyn mod_api::Commands, who: &str, pid: i32, state: &mut State) {
    let active = data_get(host, &format!("storage sacks:loadouts p{pid}.active")).and_then(|n| n.int()).unwrap_or(1);
    state.active = VarInt(active);
    state.loadouts = (1..=LOADOUTS as i32)
        .map(|k| {
            // The active set is the hotbar itself; the others are in storage.
            let list = if k == active { format!("entity {who} Inventory") } else { format!("storage sacks:loadouts p{pid}.s{k}") };
            let slots = (0..9)
                .map(|n| data_get(host, &format!("{list}[{{Slot:{n}b}}].id")).and_then(|v| v.text().map(short_id)).unwrap_or_default())
                .collect();
            Loadout { slots }
        })
        .collect();
}

/// Sets one of the datapack's trigger scores for the player, quietly: the datapack's tick runs
/// it this tick and then removes the tag.
fn trigger(host: &mut dyn ServerHost, who: &str, objective: &str, code: i32) {
    run(host, &format!("tag {who} add sacks.quiet"));
    run(host, &format!("scoreboard players set {who} {objective} {code}"));
}

fn act(host: &mut dyn ServerHost, who: &str, a: Act) {
    match (a.kind.0, a.arg.0) {
        (ACT_HELLO, _) => {
            run(host, &format!("tag {who} add sacks.modui"));
        }
        (ACT_WITHDRAW, code) if code > 0 => trigger(host, who, "sack.withdraw", code),
        (ACT_RUN, k) => {
            if let Some((_, code, _)) = ACTIONS.get(k as usize) {
                trigger(host, who, "sack.menu", *code);
            }
        }
        (ACT_TIMBER, mode) if (0..=2).contains(&mode) => {
            run(host, &format!("scoreboard players set {who} timber.mode {mode}"));
        }
        (ACT_MAGNET_OFF, off) if (0..=1).contains(&off) => {
            run(host, &format!("scoreboard players set {who} sack.magnet_off {off}"));
        }
        (ACT_AUTO_OFF, off) if (0..=1).contains(&off) => {
            run(host, &format!("scoreboard players set {who} sack.auto_off {off}"));
        }
        // An empty counter does nothing, as vanilla's pick does without the item.
        (ACT_PICK, entry) if (0..ENTRIES.len() as i32).contains(&entry) => {
            let id = ENTRIES[entry as usize].0;
            if run(host, &format!("execute if score {who} sack.{id} matches 1..")) {
                trigger(host, who, "sack.withdraw", (entry + 1) * 10 + TAKE_MOST);
            }
        }
        (ACT_MENU, code) if code > GEAR_BASE || (LOADOUT_BASE + 1..=LOADOUT_BASE + LOADOUTS as i32).contains(&code) => {
            trigger(host, who, "sack.menu", code);
        }
        _ => {}
    }
}

// ------------------------------------------------------------------ view --

/// A sidebar line.
#[derive(Clone, Copy, PartialEq)]
enum Line {
    Heading(&'static str),
    Group(usize),
    Page(Page),
    Action(usize),
}

/// What the panel shows.
#[derive(Clone, Copy, PartialEq)]
enum Page {
    Group(usize),
    Gear,
    Loadouts,
    Settings,
}

impl Page {
    fn title(self) -> &'static str {
        match self {
            Page::Group(g) => GROUPS[g].1,
            Page::Gear => "Gear",
            Page::Loadouts => "Hotbar loadouts",
            Page::Settings => "Settings",
        }
    }
}

/// The client's copy of the state, and what the player picked.
struct View {
    fresh: Option<i32>,
    // A reply from the previous opening must not unlock clicks in the new one.
    discard_reply: bool,
    full_baseline: bool,
    cap: i32,
    timber_mode: i32,
    magnet: i32,
    auto_off: i32,
    counts: Vec<i32>,
    gear: Vec<GearItem>,
    active: i32,
    loadouts: Vec<Loadout>,
    page: Page,
    search: String,
    scroll: f32,
    side_scroll: f32,
    /// The GUI size at the last draw, for the input hooks.
    size: [f32; 2],
    /// Acts waiting for the next client tick, which may send (the screen hooks may not).
    outbox: Vec<Act>,
    /// Whether this world's server has heard that the client has the mod.
    greeted: bool,
    /// The last action sent, to describe its result when the state comes back.
    pending: Option<Act>,
    /// The result of the last action and the frames left to show it.
    notice: Option<(String, u32)>,
}

impl View {
    fn scope(&self) -> i32 {
        if !self.search.is_empty() { return SEARCH; }
        match self.page {
            Page::Group(g) => g as i32,
            Page::Gear => GEAR,
            Page::Loadouts => HOTBAR,
            Page::Settings => SETTINGS,
        }
    }

    fn ready(&self) -> bool {
        self.fresh == Some(self.scope()) && self.pending.is_none() && self.outbox.is_empty()
    }

    fn open(&mut self) {
        self.fresh = None;
        self.full_baseline = false;
        self.discard_reply = self.pending.is_some();
        self.scroll = 0.0;
        self.notice = None;
        self.search.clear();
    }

    fn queue_refresh(&mut self) {
        if self.pending.is_none() && self.outbox.is_empty() && !self.ready() {
            self.outbox.push(Act { kind: VarInt(ACT_REFRESH), arg: VarInt(self.scope()) });
        }
    }

    fn apply_counts(&mut self, state: &State) {
        for (i, n) in self.counts.iter_mut().enumerate() {
            if includes(state.scope.0, i) { *n = 0; }
        }
        for c in &state.counts {
            if let Some(n) = self.counts.get_mut(c.entry.0 as usize) {
                *n = c.count.0;
            }
        }
    }
}

static VIEW: Mutex<Option<View>> = Mutex::new(None);

fn with_view<R>(f: impl FnOnce(&mut View) -> R) -> R {
    let mut guard = VIEW.lock().unwrap();
    let view = guard.get_or_insert_with(|| View {
        fresh: None,
        discard_reply: false,
        full_baseline: false,
        cap: 0,
        timber_mode: 0,
        magnet: 0,
        auto_off: 0,
        counts: vec![0; ENTRIES.len()],
        gear: Vec::new(),
        active: 1,
        loadouts: Vec::new(),
        page: Page::Group(0),
        search: String::new(),
        scroll: 0.0,
        side_scroll: 0.0,
        size: [0.0, 0.0],
        outbox: Vec::new(),
        greeted: false,
        pending: None,
        notice: None,
    });
    f(view)
}

fn send(kind: i32, arg: i32) {
    with_view(|v| v.outbox.push(Act { kind: VarInt(kind), arg: VarInt(arg) }));
}

fn side_lines() -> Vec<Line> {
    let mut lines = Vec::new();
    let mut section = "";
    for (i, (s, ..)) in GROUPS.iter().enumerate() {
        if *s != section {
            section = s;
            lines.push(Line::Heading(s));
        }
        lines.push(Line::Group(i));
    }
    lines.push(Line::Heading("Sack"));
    lines.extend((0..ACTIONS.len()).map(Line::Action).filter(|line| !SHORTCUTS.contains(line)));
    lines.push(Line::Page(Page::Settings));
    lines
}

/// Rows the panel shows now, for scrolling and clicks.
fn row_count(view: &View) -> usize {
    if !view.search.is_empty() {
        return stored(view).len();
    }
    match view.page {
        Page::Group(_) => stored(view).len(),
        Page::Gear => view.gear.len(),
        Page::Loadouts => view.loadouts.len(),
        Page::Settings => settings_rows(view).len(),
    }
}

/// The name of an item id as the sack lists it, else the id.
fn item_label(id: &str) -> String {
    ENTRIES.iter().find(|e| e.1 == id).map_or_else(|| id.replace('_', " "), |e| e.2.to_owned())
}

fn gear_label(g: &GearItem) -> String {
    let name = if g.name.is_empty() { item_label(&g.id) } else { g.name.clone() };
    if g.count.0 > 1 { format!("{name} ×{}", g.count.0) } else { name }
}

/// Rows of the panel: stored entries of the group, or every stored entry matching the search.
fn stored(view: &View) -> Vec<(usize, i32)> {
    let needle = view.search.to_lowercase();
    let mut rows: Vec<_> = ENTRIES
        .iter()
        .enumerate()
        .filter(|(i, e)| {
            view.counts.get(*i).is_some_and(|n| *n > 0)
                && if needle.is_empty() {
                    view.page == Page::Group(e.3 as usize)
                } else {
                    e.2.to_lowercase().contains(&needle)
                }
        })
        .map(|(i, _)| (i, view.counts[i]))
        .collect();
    rows.sort_by(|a, b| b.1.cmp(&a.1));
    rows
}

fn group_total(view: &View, g: usize) -> i32 {
    ENTRIES.iter().zip(&view.counts).filter(|(e, _)| e.3 as usize == g).map(|(_, n)| *n).sum()
}

const TIMBER_MODES: &[(&str, &str)] = &[
    ("Always", "Breaking a log of a grown tree with an axe fells the whole tree. Sneak to break one log."),
    ("While sneaking", "The tree falls only when you sneak while you break a log."),
    ("Off", "Logs break one at a time."),
];

/// Settings rows: label, value, what the strip says.
fn settings_rows(view: &View) -> Vec<(&'static str, String, &'static str)> {
    let mode = TIMBER_MODES.get(view.timber_mode as usize).unwrap_or(&TIMBER_MODES[0]);
    let magnet = match view.magnet {
        1 => "On",
        2 => "Off",
        _ => "Not bought",
    };
    vec![
        ("Timber", mode.0.to_owned(), mode.1),
        ("Sack magnet", magnet.to_owned(), "Pulls dropped items within a few blocks to you. Buy it under Sack upgrades."),
        (
            "Auto-store",
            if view.auto_off == 1 { "Off" } else { "On" }.to_owned(),
            "Puts picked-up materials in the sack. Off: they stay with you until you click Store all.",
        ),
    ]
}

fn press_setting(view: &mut View, k: usize) {
    let act = match k {
        0 => (ACT_TIMBER, (view.timber_mode + 1).rem_euclid(TIMBER_MODES.len() as i32)),
        1 if view.magnet != 0 => (ACT_MAGNET_OFF, (view.magnet == 1) as i32),
        2 => (ACT_AUTO_OFF, 1 - view.auto_off),
        _ => return,
    };
    view.outbox.push(Act { kind: VarInt(act.0), arg: VarInt(act.1) });
}

/// Frames a result stays in the strip (about three seconds at 60 fps).
const NOTICE_FRAMES: u32 = 180;

/// What an action did, from the counts before and after it.
fn describe(a: Act, before: &[i32], after: &[i32], gear_before: &[GearItem], gear: &[GearItem]) -> Option<String> {
    match a.kind.0 {
        ACT_WITHDRAW => {
            let entry = (a.arg.0 / 10 - 1) as usize;
            let label = ENTRIES.get(entry)?.2;
            let n = before.get(entry)? - after.get(entry)?;
            Some(match n {
                n if n > 0 => format!("Took {} {label}", thousands(n)),
                n if n < 0 => format!("Stored {} {label}", thousands(-n)),
                _ if a.arg.0 % 10 == 4 => format!("You carry no {label}"),
                _ => format!("No room in your inventory for {label}"),
            })
        }
        ACT_RUN => {
            let (label, ..) = ACTIONS.get(a.arg.0 as usize)?;
            let total = |counts: &[i32], gear: &[GearItem]| {
                counts.iter().copied().chain(gear.iter().map(|g| g.count.0)).map(i64::from).sum::<i64>()
            };
            let moved = total(after, gear) - total(before, gear_before);
            Some(if gear.len() == MAX_GEAR {
                format!("{label}: Gear limit hides the total")
            } else if moved == 1 {
                format!("{label}: 1 item stored")
            } else if moved > 1 {
                format!("{label}: {} items stored", thousands(moved as i32))
            } else {
                format!("{label}: nothing to move")
            })
        }
        _ => None,
    }
}

// ---------------------------------------------------------------- layout --

const PURPLE: u32 = 0xFF5E3FD3;
const PURPLE_SOFT: u32 = 0xFFC1B2FF;
const PANEL: u32 = 0xB0262230;
const PANEL_EDGE: u32 = 0x40FFFFFF;
const ROW_LINE: u32 = 0x18FFFFFF;
const TEXT: u32 = 0xFFFFFFFF;
const DIM: u32 = 0xFFA8A3B5;
const FAINT: u32 = 0xFF9E98AC;
const ROW_H: f32 = 20.0;
const SIDE_H: f32 = 14.0;

const SHORTCUTS: [Line; 3] = [Line::Page(Page::Gear), Line::Page(Page::Loadouts), Line::Action(STORE_ALL)];
const SHORTCUT_H: f32 = 18.0;

/// Screen regions in GUI pixels, from the GUI size.
struct Layout {
    side: [f32; 4],
    search: [f32; 4],
    shortcuts: [(Line, [f32; 4]); SHORTCUTS.len()],
    /// Only the list between the shortcuts and Done scrolls.
    list: [f32; 4],
    done: [f32; 4],
    panel: [f32; 4],
    rows: [f32; 4],
    strip: [f32; 4],
}

fn layout([w, h]: [f32; 2]) -> Layout {
    let m = 10.0;
    let side_w = (w * 0.28).clamp(120.0, 160.0);
    let px = m + side_w + m;
    let strip_h = 34.0;
    let panel = [px, m, w - px - m, h - 2.0 * m - strip_h - 6.0];
    let top = m + 32.0;
    let shortcuts = std::array::from_fn(|i| {
        let y = top + i as f32 * SHORTCUT_H;
        (SHORTCUTS[i], [m, y, side_w, SHORTCUT_H - 2.0])
    });
    let list_y = top + SHORTCUTS.len() as f32 * SHORTCUT_H + 2.0;
    Layout {
        side: [m, m, side_w, h - 2.0 * m],
        search: [m, m + 13.0, side_w, 14.0],
        shortcuts,
        list: [m, list_y, side_w, (h - m - 26.0 - list_y).max(0.0)],
        done: [m, h - m - 20.0, side_w, 20.0],
        rows: [panel[0] + 8.0, panel[1] + 26.0, panel[2] - 16.0, panel[3] - 32.0],
        panel,
        strip: [px, h - m - strip_h, w - px - m, strip_h],
    }
}

fn inside([x, y]: [f32; 2], [rx, ry, rw, rh]: [f32; 4]) -> bool {
    x >= rx && x < rx + rw && y >= ry && y < ry + rh
}

/// Each sidebar line with its rectangle, scrolled.
fn side_rects(l: &Layout, scroll: f32) -> Vec<(Line, [f32; 4])> {
    side_lines()
        .into_iter()
        .enumerate()
        .map(|(k, line)| (line, [l.list[0], l.list[1] + k as f32 * SIDE_H - scroll, l.list[2], SIDE_H]))
        .collect()
}

fn side_hit(l: &Layout, scroll: f32, at: [f32; 2]) -> Option<Line> {
    if inside(at, l.list) {
        return side_rects(l, scroll).into_iter().find(|(_, r)| inside(at, *r)).map(|(line, _)| line);
    }
    l.shortcuts.iter().find(|(_, r)| inside(at, *r)).map(|(line, _)| *line)
}

fn outline(d: &mut dyn mod_api::DrawContext, [x, y, w, h]: [f32; 4], c: u32) {
    d.fill([x, y, w, 1.0], c);
    d.fill([x, y + h - 1.0, w, 1.0], c);
    d.fill([x, y, 1.0, h], c);
    d.fill([x + w - 1.0, y, 1.0, h], c);
}

fn thousands(n: i32) -> String {
    let s = n.to_string();
    let mut out = String::new();
    for (i, c) in s.chars().enumerate() {
        if i > 0 && (s.len() - i) % 3 == 0 {
            out.push(',');
        }
        out.push(c);
    }
    out
}

fn item(d: &mut dyn mod_api::DrawContext, host: &dyn ClientHost, id: &str, at: [f32; 2]) {
    let key = mod_api::Identifier::from_parts("minecraft", id).ok().and_then(|i| host.item_key(&i));
    if let Some(key) = key {
        d.item(key, at, 16.0);
    }
}

/// Text cut to `width` GUI pixels, with "…" when cut.
fn fit(d: &dyn mod_api::DrawContext, text: &str, width: f32) -> String {
    if d.text_width(text) <= width {
        return text.to_owned();
    }
    let mut out = String::new();
    for c in text.chars() {
        if d.text_width(&format!("{out}{c}…")) > width {
            break;
        }
        out.push(c);
    }
    format!("{out}…")
}

fn scrollbar(d: &mut dyn mod_api::DrawContext, [x, y, w, h]: [f32; 4], content: f32, scroll: f32) {
    if content <= h {
        return;
    }
    let bar_h = (h * h / content).max(12.0);
    let bar_y = y + (h - bar_h) * (scroll / (content - h));
    d.fill([x + w + 3.0, y, 2.0, h], 0x20FFFFFF);
    d.fill([x + w + 3.0, bar_y, 2.0, bar_h], 0x80FFFFFF);
}

/// The header owns action results. Hover hints stay in the strip below the list.
fn next_notice(notice: &mut Option<(String, u32)>) -> Option<&str> {
    let (text, frames) = notice.as_mut()?;
    *frames = frames.checked_sub(1)?;
    Some(text)
}

fn draw(d: &mut dyn mod_api::DrawContext, host: &dyn ClientHost, mouse: [f32; 2], view: &mut View) {
    let size = d.size();
    view.size = size;
    let l = layout(size);
    // Horizon's own screens blur the world and the HUD behind them.
    host.apply_screen_blur();
    d.fill([0.0, 0.0, size[0], size[1]], 0x60000000);
    let mut strip: Option<(Option<&str>, String, String)> = None;

    // Sidebar: title, search, groups by section, the sack's actions and settings, Done.
    let [sx, sy, sw, _] = l.side;
    let side = [sx - 4.0, sy - 4.0, sw + 8.0, l.side[3] + 8.0];
    d.fill(side, 0xDF1D1926);
    outline(d, side, PANEL_EDGE);
    d.fill([sx, sy + 2.0, 5.0, 5.0], PURPLE_SOFT);
    d.text("Sack", [sx + 8.0, sy], TEXT, true);
    d.fill(l.search, 0x50000000);
    outline(d, l.search, if view.search.is_empty() { 0x30FFFFFF } else { PURPLE_SOFT });
    if view.search.is_empty() {
        d.text("Type to search", [sx + 4.0, l.search[1] + 3.0], FAINT, false);
    } else {
        let shown = fit(d, &view.search, sw - 12.0);
        d.text(&format!("{shown}_"), [sx + 4.0, l.search[1] + 3.0], TEXT, false);
    }
    for (line, rect) in l.shortcuts {
        let [x, y, w, _] = rect;
        let hover = inside(mouse, rect);
        match line {
            Line::Page(p) => {
                let selected = view.search.is_empty() && view.page == p;
                d.fill(rect, if selected || hover { 0x30FFFFFF } else { 0x12FFFFFF });
                if selected {
                    d.fill([x, y, 2.0, rect[3]], PURPLE_SOFT);
                }
                d.text(p.title(), [x + 8.0, y + 4.0], TEXT, true);
                if p == Page::Gear && view.fresh == Some(GEAR) {
                    let n = view.gear.len().to_string();
                    let nw = d.text_width(&n);
                    d.text(&n, [x + w - nw - 8.0, y + 4.0], DIM, true);
                }
            }
            Line::Action(k) => {
                d.fill(rect, if hover { 0xFF7356E8 } else { PURPLE });
                let (label, _, hint) = ACTIONS[k];
                d.text(label, [x + 8.0, y + 4.0], TEXT, true);
                if hover {
                    strip = Some((None, label.to_owned(), hint.to_owned()));
                }
            }
            _ => unreachable!(),
        }
    }
    let side_content = side_lines().len() as f32 * SIDE_H;
    view.side_scroll = view.side_scroll.min((side_content - l.list[3]).max(0.0));
    let _ = d.push_clip(l.list);
    for (line, rect) in side_rects(&l, view.side_scroll) {
        let [x, y, w, h] = rect;
        let hover = inside(mouse, rect) && inside(mouse, l.list);
        let selected = match line {
            Line::Group(g) => view.search.is_empty() && view.page == Page::Group(g),
            Line::Page(p) => view.search.is_empty() && view.page == p,
            _ => false,
        };
        if selected {
            d.fill(rect, 0x30FFFFFF);
            d.fill([x, y, 2.0, h], PURPLE_SOFT);
        } else if hover && !matches!(line, Line::Heading(_)) {
            d.fill(rect, 0x18FFFFFF);
        }
        let ty = y + (h - 8.0) / 2.0;
        match line {
            Line::Heading(s) => d.text(s, [x + 2.0, y + h - 9.0], DIM, true),
            Line::Group(g) => {
                let colour = if group_total(view, g) > 0 { TEXT } else { FAINT };
                d.text(&fit(d, GROUPS[g].1, w - 12.0), [x + 8.0, ty], colour, true);
            }
            Line::Page(p) => d.text(p.title(), [x + 8.0, ty], TEXT, true),
            Line::Action(k) => {
                d.text(&fit(d, &format!("{} ›", ACTIONS[k].0), w - 12.0), [x + 8.0, ty], PURPLE_SOFT, true);
                if hover {
                    strip = Some((None, ACTIONS[k].0.to_owned(), ACTIONS[k].2.to_owned()));
                }
            }
        }
    }
    let _ = d.pop_clip();
    let [lx, ly, lw, lh] = l.list;
    scrollbar(d, [lx, ly, lw - 5.0, lh], side_content, view.side_scroll);
    d.fill(l.done, if inside(mouse, l.done) { 0x30FFFFFF } else { 0x12FFFFFF });
    outline(d, l.done, PANEL_EDGE);
    let tw = d.text_width("Done");
    d.text("Done", [l.done[0] + (l.done[2] - tw) / 2.0, l.done[1] + 6.0], TEXT, true);

    // Panel: the page's title, then its rows.
    d.fill(l.panel, PANEL);
    outline(d, l.panel, PANEL_EDGE);
    let title = if view.search.is_empty() { view.page.title().to_owned() } else { format!("Search: {}", view.search) };
    let [hx, hy, hw, _] = l.panel;
    let mut title_width = hw - 16.0;
    if let Some(result) = next_notice(&mut view.notice) {
        let shown = fit(d, result, title_width);
        let width = d.text_width(&shown);
        d.text(&shown, [hx + hw - 8.0 - width, hy + 8.0], PURPLE_SOFT, true);
        title_width -= width + 10.0;
    }
    if title_width > 24.0 {
        d.text(&fit(d, &title, title_width), [hx + 8.0, hy + 8.0], TEXT, true);
    }
    d.fill([l.panel[0] + 6.0, l.panel[1] + 21.0, l.panel[2] - 12.0, 1.0], PANEL_EDGE);
    let [rx, ry, rw, rh] = l.rows;
    let _ = d.push_clip(l.rows);
    let page = if view.search.is_empty() { view.page } else { Page::Group(usize::MAX) };
    let content = if page == Page::Gear {
        if view.ready() && view.gear.is_empty() {
            d.text("Nothing in Gear yet.", [rx + 4.0, ry + 6.0], DIM, true);
        }
        for (k, g) in view.gear.iter().enumerate() {
            let y = ry + k as f32 * ROW_H - view.scroll;
            if y + ROW_H < ry || y > ry + rh {
                continue;
            }
            let row = [rx, y, rw, ROW_H];
            let label = gear_label(g);
            if inside(mouse, row) && inside(mouse, l.rows) {
                d.fill(row, 0x14FFFFFF);
                let kind = if g.enchanted.0 == 1 { "Enchanted. " } else { "" };
                strip = Some((None, label.clone(), format!("{kind}Click to take it out.")));
            }
            item(d, host, &g.id, [rx + 4.0, y + 2.0]);
            d.text(&fit(d, &label, rw - 50.0), [rx + 26.0, y + 6.0], TEXT, true);
            if g.enchanted.0 == 1 {
                let w = d.text_width("✦");
                d.text("✦", [rx + rw - w - 6.0, y + 6.0], PURPLE_SOFT, true);
            }
            d.fill([rx, y + ROW_H - 1.0, rw, 1.0], ROW_LINE);
        }
        if strip.is_none() {
            strip = Some((None, "Gear".to_owned(), "Tools, armour and items with their own data. Store all puts them here.".to_owned()));
        }
        view.gear.len() as f32 * ROW_H
    } else if page == Page::Loadouts {
        for (k, set) in view.loadouts.iter().enumerate() {
            let y = ry + k as f32 * ROW_H;
            let row = [rx, y, rw, ROW_H];
            let active = view.active == k as i32 + 1;
            if inside(mouse, row) {
                d.fill(row, 0x14FFFFFF);
                strip = Some(if active {
                    (None, format!("Set {}: your hotbar now", k + 1), "Pick another set to swap it out.".to_owned())
                } else {
                    (None, format!("Set {}", k + 1), "Click: your hotbar goes into the active set, this set comes out. The sack stays.".to_owned())
                });
            }
            d.text(&format!("Set {}", k + 1), [rx + 6.0, y + 6.0], if active { PURPLE_SOFT } else { TEXT }, true);
            let mut x = rx + 46.0;
            for id in set.slots.iter() {
                if !id.is_empty() {
                    item(d, host, id, [x, y + 2.0]);
                }
                x += 18.0;
            }
            if set.slots.iter().all(String::is_empty) {
                d.text("empty", [rx + 46.0, y + 6.0], FAINT, true);
            }
            if active {
                let w = d.text_width("In hotbar");
                d.text("In hotbar", [rx + rw - w - 6.0, y + 6.0], PURPLE_SOFT, true);
            }
            d.fill([rx, y + ROW_H - 1.0, rw, 1.0], ROW_LINE);
        }
        if strip.is_none() {
            strip = Some((None, "Hotbar loadouts".to_owned(), "Swap your whole hotbar for a saved set. The sack stays in its slot.".to_owned()));
        }
        view.loadouts.len() as f32 * ROW_H
    } else if page == Page::Settings {
        let rows = settings_rows(view);
        for (k, (label, value, about)) in rows.iter().enumerate() {
            let y = ry + k as f32 * ROW_H;
            let row = [rx, y, rw, ROW_H];
            if inside(mouse, row) {
                d.fill(row, 0x14FFFFFF);
                strip = Some((None, format!("{label}: {value}"), (*about).to_owned()));
            }
            d.text(label, [rx + 6.0, y + 6.0], TEXT, true);
            let w = d.text_width(value);
            d.text(value, [rx + rw - w - 6.0, y + 6.0], PURPLE_SOFT, true);
            d.fill([rx, y + ROW_H - 1.0, rw, 1.0], ROW_LINE);
        }
        if strip.is_none() {
            strip = Some((None, "Settings".to_owned(), "Click a setting to change it. Only you are affected.".to_owned()));
        }
        rows.len() as f32 * ROW_H
    } else {
        let rows = stored(view);
        if view.ready() && rows.is_empty() {
            let empty = if view.search.is_empty() { "Nothing stored in this group." } else { "Nothing stored matches." };
            d.text(empty, [rx + 4.0, ry + 6.0], DIM, true);
        }
        for (k, (entry, count)) in rows.iter().enumerate() {
            let y = ry + k as f32 * ROW_H - view.scroll;
            if y + ROW_H < ry || y > ry + rh {
                continue;
            }
            let row = [rx, y, rw, ROW_H];
            let (_, item_id, label, _) = ENTRIES[*entry];
            if inside(mouse, row) && inside(mouse, l.rows) {
                d.fill(row, 0x14FFFFFF);
                strip = Some((
                    Some(item_id),
                    format!("{label}: {} of {}", thousands(*count), thousands(view.cap)),
                    "Click 64 · Shift 16 · Right-click 1 · Middle: store yours".to_owned(),
                ));
            }
            item(d, host, item_id, [rx + 4.0, y + 2.0]);
            d.text(label, [rx + 26.0, y + 6.0], TEXT, true);
            let n = thousands(*count);
            let w = d.text_width(&n);
            d.text(&n, [rx + rw - w - 6.0, y + 6.0], DIM, true);
            d.fill([rx, y + ROW_H - 1.0, rw, 1.0], ROW_LINE);
        }
        if strip.is_none() {
            let total: i32 = rows.iter().map(|r| r.1).sum();
            strip = Some((
                None,
                title.clone(),
                format!("{} kinds, {} items. Each kind holds up to {}.", rows.len(), thousands(total), thousands(view.cap)),
            ));
        }
        rows.len() as f32 * ROW_H
    };
    let _ = d.pop_clip();
    scrollbar(d, l.rows, content, view.scroll);

    // Strip: what the row under the mouse is or does.
    d.fill(l.strip, PANEL);
    outline(d, l.strip, PANEL_EDGE);
    let [tx, ty, tw, _] = l.strip;
    if !view.ready() {
        strip = Some((None, "Refreshing…".to_owned(), "Cached rows cannot be clicked until the server replies.".to_owned()));
    }
    if let Some((icon, head, line)) = strip {
        let x = match icon {
            Some(id) => {
                item(d, host, id, [tx + 8.0, ty + 9.0]);
                tx + 30.0
            }
            None => tx + 8.0,
        };
        d.text(&fit(d, &head, tw - (x - tx) - 8.0), [x, ty + 7.0], TEXT, true);
        d.text(&fit(d, &line, tw - (x - tx) - 8.0), [x, ty + 19.0], DIM, true);
    }
}

// ----------------------------------------------------------------- hooks --

#[derive(Default)]
struct Mod;

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
        r.register_key_mapping(
            KeyRegistration::new(OPEN_MAPPING, "key.keyboard.v")
                .label("Open sack")
                .modifiers(ClientModifiers::new(0))
                .context(KeyConflictContext::InGame),
        );
        let mut payloads = r.payload_handlers();
        // Optional: a client without the mod still joins, and gets the datapack's dialogs.
        let mut v = payloads.registrar("3").optional();
        let act_token = v.play_to_server_typed::<Act>(PayloadId("sack_ui:act".into()), |a, cx| {
            let player = cx.player().map_err(|e| format!("{e:?}"))?;
            QUEUE.lock().unwrap().push_back((player.uuid(), a));
            Ok(())
        });
        let state_token = v.play_to_client_typed::<State>(PayloadId("sack_ui:state".into()), |s, cx| {
            if s.scope.0 == OPEN {
                if let Ok(host) = cx.client_host() {
                    with_view(View::open);
                    host.mod_screen_open(ID);
                }
                return Ok(());
            }
            with_view(|view| {
                let Some(a) = view.pending.take() else { return };
                if std::mem::take(&mut view.discard_reply) || read_scope(a) != s.scope.0 {
                    view.fresh = None;
                    return;
                }
                let before = view.counts.clone();
                view.apply_counts(&s);
                view.cap = s.cap.0;
                view.timber_mode = s.timber_mode.0;
                view.magnet = s.magnet.0;
                view.auto_off = s.auto_off.0;
                let mut gear_before = Vec::new();
                if matches!(s.scope.0, ALL | GEAR) {
                    gear_before = std::mem::replace(&mut view.gear, s.gear.clone());
                }
                if matches!(s.scope.0, ALL | HOTBAR) {
                    view.active = s.active.0;
                    view.loadouts = s.loadouts.clone();
                }
                view.fresh = match s.scope.0 {
                    ALL => Some(view.scope()),
                    scope if scope >= SINGLE => view.fresh,
                    scope => Some(scope),
                };
                if a.kind.0 != ACT_REFRESH {
                    let text = match a.kind.0 {
                        ACT_RUN if !view.full_baseline => Some("Sack refreshed. See the action bar for the result.".to_owned()),
                        ACT_MENU if a.arg.0 > GEAR_BASE => {
                            let taken = gear_before.get((a.arg.0 - GEAR_BASE - 1) as usize);
                            match taken {
                                Some(g) if view.gear.len() < gear_before.len() => Some(format!("Took {}", gear_label(g))),
                                _ => Some("Nothing taken".to_owned()),
                            }
                        }
                        ACT_MENU => Some(format!("Set {} is in your hotbar", view.active)),
                        _ => describe(a, &before, &view.counts, &gear_before, &view.gear),
                    };
                    view.notice = text.map(|n| (n, NOTICE_FRAMES));
                    if s.scope.0 == ALL { view.full_baseline = true; }
                }
                let rows = row_count(view) as f32 * ROW_H;
                let visible = layout(view.size).rows[3];
                view.scroll = view.scroll.min((rows - visible).max(0.0));
            });
            Ok(())
        });
        let _ = ACT.set(act_token);
        let _ = STATE.set(state_token);
    }

    /// The tag is re-added by the client's hello, so a player who drops the mod gets dialogs again.
    fn player_logged_in(&self, host: &mut dyn ServerHost, event: &mut PlayerLoggedInEvent<'_>) {
        QUEUE.lock().unwrap().retain(|(uuid, _)| *uuid != event.player);
        READS.lock().unwrap().retain(|(uuid, _)| *uuid != event.player);
        let who = uuid_text(event.player);
        run(host, &format!("tag {who} remove sacks.modui"));
        run(host, &format!("tag {who} remove sacks.quiet"));
    }

    /// The datapack sets sack.uiopen when a player tagged sacks.modui right-clicks the sack.
    /// Share the read budget across players. Give the datapack a tick after each action.
    fn server_tick(&self, host: &mut dyn ServerHost, event: &mut ServerTickEvent<'_>) {
        if !matches!(event.phase, ServerTickPhase::ServerTickStart { .. }) {
            return;
        }
        let players = host.players().server_players();
        if run(host, "execute if entity @a[scores={sack.uiopen=1..}]") {
            for player in &players {
                let who = uuid_text(player.uuid());
                if run(host, &format!("execute if score {who} sack.uiopen matches 1..")) {
                    run(host, &format!("scoreboard players set {who} sack.uiopen 0"));
                    if let Some(token) = STATE.get() {
                        let _ = token.send(host, *player, &SackRead::new(OPEN).state);
                    }
                }
            }
        }
        let queued = QUEUE.lock().unwrap().pop_front();
        if let Some((uuid, a)) = queued {
            // Creative has its own pick.
            let refused = |p: &PlayerRef| a.kind.0 == ACT_PICK && p.game_mode(host) != Some(GameMode::Survival);
            if players.iter().any(|p| p.uuid() == uuid && !refused(p)) {
                act(host, &uuid_text(uuid), a);
                if !silent(a) {
                    READS.lock().unwrap().push_back((uuid, SackRead::new(read_scope(a))));
                }
                if a.kind.0 != ACT_REFRESH { return; }
            }
        }
        let pending = READS.lock().unwrap().pop_front();
        if let Some((uuid, mut read)) = pending {
            let Some(player) = players.iter().find(|p| p.uuid() == uuid) else { return };
            if !read.advance(host.commands(), &uuid_text(uuid)) {
                READS.lock().unwrap().push_back((uuid, read));
            } else if let Some(token) = STATE.get() {
                let _ = token.send(host, *player, &read.state);
            }
            return;
        }
    }

    /// Survival's middle click on a block the player does not carry asks the sack for it.
    fn client_pick(&self, host: &mut dyn ClientHost, event: &mut ClientPickEvent<'_>) -> Flow {
        let Some(CrosshairTarget::Block { state, .. }) = host.crosshair_target() else { return Flow::Continue };
        let Some(entry) = event.block.and_then(|_| pick_entry(&state.block().id(host))) else {
            return Flow::Continue;
        };
        let mut pick = PICK.lock().unwrap();
        if pick.is_none() && !carries(host, entry) {
            *pick = Some((entry, PICK_TICKS));
            send(ACT_PICK, entry as i32);
        }
        Flow::Continue
    }

    fn client_tick_pre(&self, host: &mut dyn ClientHost, _: &mut ClientTickPreEvent) {
        if host.local_player().is_none() {
            *VIEW.lock().unwrap() = None;
            return;
        }
        if !with_view(|v| std::mem::replace(&mut v.greeted, true)) {
            send(ACT_HELLO, 0);
        }
        if host.consume_click(ID, OPEN_MAPPING) {
            with_view(View::open);
            host.mod_screen_open(ID);
            with_view(View::queue_refresh);
        } else if host.mod_screen() == Some(ID) {
            with_view(View::queue_refresh);
        }
        // Once the stack arrives, the game's own pick finds it and puts it in the hand.
        let waiting = PICK.lock().unwrap().take();
        if let Some((entry, ticks)) = waiting {
            if carries(host, entry) {
                let _ = host.click_mapping("key.pickItem");
            } else if ticks > 0 {
                *PICK.lock().unwrap() = Some((entry, ticks - 1));
            }
        }
        let outbox = with_view(|v| std::mem::take(&mut v.outbox));
        if let Some(token) = ACT.get() {
            for a in outbox {
                if a.kind.0 == ACT_RUN && a.arg.0 < 0 {
                    host.mod_screen_close(ID);
                    continue;
                }
                if token.send(host, &a).is_ok() && !silent(a) {
                    with_view(|v| v.pending = Some(a));
                }
            }
        }
    }

    fn screen_render_post(&self, host: &dyn ClientHost, event: &mut ScreenRenderPostEvent<'_>) {
        if host.mod_screen() != Some(ID) {
            return;
        }
        let mouse = event.screen.mouse;
        with_view(|v| draw(&mut *event.draw, host, mouse, v));
    }

    fn screen_mouse_button_pressed_pre(
        &self,
        host: &dyn ClientHost,
        event: &mut ScreenMouseButtonPressedPreEvent<'_>,
    ) -> Flow {
        if host.mod_screen() != Some(ID) {
            return Flow::Continue;
        }
        let (at, button, shift) = (event.screen.mouse, event.button, event.modifiers & 1 != 0);
        with_view(|v| {
            let l = layout(v.size);
            if inside(at, l.done) {
                // Closing needs the &mut host of the next client tick: a negative ACT_RUN asks.
                v.outbox.push(Act { kind: VarInt(ACT_RUN), arg: VarInt(-1) });
                return;
            }
            if let Some(line) = side_hit(&l, v.side_scroll, at) {
                match line {
                    Line::Group(g) => v.page = Page::Group(g),
                    Line::Page(p) => v.page = p,
                    Line::Action(k) => {
                        if button == 0 && v.ready() {
                            v.outbox.push(Act { kind: VarInt(ACT_RUN), arg: VarInt(k as i32) });
                        }
                        return;
                    }
                    Line::Heading(_) => return,
                }
                v.search.clear();
                v.scroll = 0.0;
                return;
            }
            // A second click on a stale Gear index could withdraw the next item instead.
            if !inside(at, l.rows) || !v.ready() {
                return;
            }
            let page = if v.search.is_empty() { Some(v.page) } else { None };
            let fixed = matches!(page, Some(Page::Settings | Page::Loadouts));
            let k = ((at[1] - l.rows[1] + if fixed { 0.0 } else { v.scroll }) / ROW_H) as usize;
            if k >= row_count(v) {
                return;
            }
            let menu = |code: i32| Act { kind: VarInt(ACT_MENU), arg: VarInt(code) };
            // Gear, Loadouts and Settings rows take a left click only.
            match page {
                Some(Page::Settings | Page::Gear | Page::Loadouts) if button != 0 => return,
                Some(Page::Settings) => return press_setting(v, k),
                Some(Page::Gear) => return v.outbox.push(menu(GEAR_BASE + 1 + k as i32)),
                Some(Page::Loadouts) => {
                    if v.active != k as i32 + 1 {
                        v.outbox.push(menu(LOADOUT_BASE + 1 + k as i32));
                    }
                    return;
                }
                _ => {}
            }
            if let Some((entry, _)) = stored(v).get(k) {
                // sack.withdraw: (entry + 1) * 10, plus 1 (one), 2 (16), 3 (64) or 4 (store yours).
                let offset = match (button, shift) {
                    (0, false) => 3,
                    (0, true) => 2,
                    (1, _) => 1,
                    (2, _) => 4,
                    _ => return,
                };
                v.outbox.push(Act { kind: VarInt(ACT_WITHDRAW), arg: VarInt((*entry as i32 + 1) * 10 + offset) });
            }
        });
        Flow::Cancel
    }

    fn screen_mouse_scrolled_pre(
        &self,
        host: &dyn ClientHost,
        event: &mut ScreenMouseScrolledPreEvent<'_>,
    ) -> Flow {
        if host.mod_screen() != Some(ID) {
            return Flow::Continue;
        }
        let (at, dy) = (event.screen.mouse, event.scroll[1] as f32);
        with_view(|v| {
            let l = layout(v.size);
            if inside(at, l.list) {
                let content = side_lines().len() as f32 * SIDE_H;
                v.side_scroll = (v.side_scroll - dy * SIDE_H).clamp(0.0, (content - l.list[3]).max(0.0));
            } else {
                let content = row_count(v) as f32 * ROW_H;
                v.scroll = (v.scroll - dy * ROW_H).clamp(0.0, (content - l.rows[3]).max(0.0));
            }
        });
        Flow::Cancel
    }

    /// Typing goes to the search; it is the only text field.
    fn screen_char_typed_pre(&self, host: &dyn ClientHost, event: &mut ScreenCharTypedPreEvent<'_>) -> Flow {
        if host.mod_screen() != Some(ID) {
            return Flow::Continue;
        }
        let c = event.c;
        if !c.is_control() {
            with_view(|v| {
                if v.search.chars().count() < 32 {
                    v.search.push(c);
                    v.scroll = 0.0;
                }
            });
        }
        Flow::Cancel
    }

    fn screen_key_pressed_pre(&self, host: &dyn ClientHost, event: &mut ScreenKeyPressedPreEvent<'_>) -> Flow {
        if host.mod_screen() != Some(ID) || event.key != "key.keyboard.backspace" {
            return Flow::Continue;
        }
        with_view(|v| {
            v.search.pop();
            v.scroll = 0.0;
        });
        Flow::Cancel
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Default)]
    struct SackCommands {
        calls: usize,
        feedback: bool,
        gear: usize,
    }

    impl mod_api::Commands for SackCommands {
        fn run_command(&mut self, line: &str) -> bool {
            self.calls += 1;
            match line {
                "gamerule send_command_feedback true" => self.feedback = true,
                "gamerule send_command_feedback false" => self.feedback = false,
                _ => return false,
            }
            true
        }

        fn run_command_with_output(&mut self, line: &str) -> mod_api::CommandResult {
            self.calls += 1;
            let response = if line == "gamerule send_command_feedback" {
                self.feedback.to_string()
            } else {
                assert!(self.feedback);
                if line.starts_with("scoreboard players get test ") {
                    "test has 3 points".to_owned()
                } else if let Some(item) = line.strip_prefix("data get storage sacks:gear p3[")
                    .and_then(|s| s.strip_suffix("].id"))
                    .and_then(|s| s.parse::<usize>().ok())
                    .filter(|&i| i < self.gear)
                {
                    format!("Storage has the following contents: \"minecraft:item_{item}\"")
                } else {
                    return mod_api::CommandResult::new(false, vec![]);
                }
            };
            mod_api::CommandResult::new(true, vec![response])
        }
    }

    #[test]
    fn opening_reads_one_group_and_withdrawals_read_one_score() {
        let mut host = SackCommands { feedback: false, gear: 200, calls: 0 };
        let mut read = SackRead::new(0);
        assert!(read.advance(&mut host, "test"));
        let mining = ENTRIES.iter().filter(|e| e.3 == 0).count();
        assert_eq!(read.state.counts.len(), mining);
        assert!(host.calls <= mining + 10);
        assert!(read.state.gear.is_empty() && read.state.loadouts.is_empty());
        let index = read.state.counts[0].entry.0;
        let scope = read_scope(Act { kind: VarInt(ACT_WITHDRAW), arg: VarInt(10 * (index + 1) + 1) });
        let mut one = SackRead::new(scope);
        host.calls = 0;
        assert!(one.advance(&mut host, "test"));
        assert!(host.calls <= 11);
        assert_eq!(one.state.counts.len(), 1);
        assert_eq!(one.state.counts[0].entry.0, index);
        assert!(!host.feedback);
    }

    #[test]
    fn cache_is_read_only_on_reopen_and_missing_scores_clear_only_their_section() {
        with_view(|v| {
            v.counts.fill(9);
            v.fresh = Some(0);
            v.open();
            assert!(!v.ready());
            v.queue_refresh();
            assert_eq!(v.outbox.len(), 1);
            v.pending = v.outbox.pop();
            v.open();
            assert!(v.discard_reply);
            v.apply_counts(&SackRead::new(0).state);
            for (i, n) in v.counts.iter().enumerate() {
                assert_eq!(*n, if ENTRIES[i].3 == 0 { 0 } else { 9 });
            }
        });
        *VIEW.lock().unwrap() = None;
    }

    #[test]
    fn a_picked_block_finds_its_item() {
        let item = |block| pick_entry(block).map(|i| ENTRIES[i].1);
        assert_eq!(item("minecraft:cobblestone"), Some("cobblestone"));
        assert_eq!(item("minecraft:wall_torch"), Some("torch"));
        assert_eq!(item("minecraft:oak_wall_sign"), Some("oak_sign"));
        assert_eq!(item("minecraft:cobblestone_wall"), Some("cobblestone_wall"));
        assert_eq!(item("minecraft:redstone_wire"), Some("redstone"));
        assert_eq!(item("minecraft:air"), None);
    }

    #[test]
    fn large_reads_bound_each_tick_and_restore_feedback() {
        for (feedback, gear) in [(false, 0), (true, GEAR_PER_TICK + 1), (false, MAX_GEAR + 1)] {
            let mut host = SackCommands { feedback, gear, calls: 0 };
            let mut read = SackRead::new(ALL);
            let mut ticks = 0;
            loop {
                host.calls = 0;
                let done = read.advance(&mut host, "test");
                ticks += 1;
                assert_eq!(host.feedback, feedback);
                assert!(host.calls <= 140, "{} commands in tick {ticks}", host.calls);
                if done { break; }
                assert!(ticks < 64);
                assert!(read.state.loadouts.is_empty());
            }
            assert_eq!(read.state.scope.0, ALL);
            assert_eq!(read.state.cap.0, 3);
            assert_eq!(read.state.counts.len(), ENTRIES.len());
            for (i, c) in read.state.counts.iter().enumerate() {
                assert_eq!((c.entry.0, c.count.0), (i as i32, 3));
            }
            assert_eq!(read.state.gear.len(), gear.min(MAX_GEAR));
            for (i, g) in read.state.gear.iter().enumerate() {
                assert_eq!(g.id, format!("item_{i}"));
            }
            assert_eq!(read.state.loadouts.len(), LOADOUTS);
        }
    }

    #[test]
    fn shortcuts_stay_above_the_scrolled_list() {
        for size in [[320.0, 240.0], [541.0, 306.0], [960.0, 540.0]] {
            let l = layout(size);
            let bottom = (side_lines().len() as f32 * SIDE_H - l.list[3]).max(0.0);
            let mut last = l.search[1] + l.search[3];
            for (line, [x, y, w, h]) in l.shortcuts {
                assert!(y >= last && y + h <= l.list[1]);
                last = y + h;
                for scroll in [0.0, bottom] {
                    assert!(side_hit(&l, scroll, [x + w / 2.0, y + h / 2.0]) == Some(line));
                }
                assert!(!side_lines().contains(&line));
            }
            assert!(side_hit(&l, 0.0, [l.list[0], l.list[1] + SIDE_H]) == Some(Line::Group(0)));
            assert!(side_hit(&l, bottom, [l.done[0], l.done[1]]).is_none());
        }
    }

    #[test]
    fn store_all_counts_gear_even_when_material_totals_do_not_change() {
        let store = Act { kind: VarInt(ACT_RUN), arg: VarInt(STORE_ALL as i32) };
        let gear = [GearItem {
            id: "bow".into(), name: String::new(), count: VarInt(1), enchanted: VarInt(1),
        }];
        let result = describe(store, &[42], &[42], &[], &gear);
        assert_eq!(result.as_deref(), Some("Store all: 1 item stored"));
        let result = describe(store, &[42], &[46], &gear, &gear);
        assert_eq!(result.as_deref(), Some("Store all: 4 items stored"));
        let result = describe(store, &[42], &[42], &gear, &gear);
        assert_eq!(result.as_deref(), Some("Store all: nothing to move"));
    }

    #[test]
    fn result_stays_in_the_header_until_it_expires() {
        let mut notice = Some(("Took 64 Cobblestone".into(), 2));
        for _ in 0..2 {
            assert_eq!(next_notice(&mut notice), Some("Took 64 Cobblestone"));
        }
        assert_eq!(next_notice(&mut notice), None);
    }

    #[test]
    fn reads_single_values_from_data_get_output() {
        assert_eq!(parse_snbt(r#""minecraft:diamond_sword""#).and_then(|n| n.text().map(short_id)), Some("diamond_sword".into()));
        assert_eq!(parse_snbt("64").and_then(|n| n.int()), Some(64));
        assert_eq!(parse_snbt("3b").and_then(|n| n.int()), Some(3));
        let name = parse_snbt(r#"{text: "Bob \"the\" blade", italic: 0b, extra: [" II"]}"#).unwrap();
        assert_eq!(name_text(&name), "Bob \"the\" blade II");
        assert_eq!(name_text(&parse_snbt(r#""Tools & Stuff""#).unwrap()), "Tools & Stuff");
    }

    #[test]
    fn reads_nested_compounds_and_typed_arrays() {
        let n = parse_snbt(r#"{components: {"minecraft:damage": 12, "minecraft:x": [I; 1, 2]}, count: 3, id: "minecraft:bow"}"#).unwrap();
        assert_eq!(n.get("count").and_then(Nbt::int), Some(3));
        assert_eq!(n.get("components").and_then(|c| c.get("minecraft:damage")).and_then(Nbt::int), Some(12));
    }
}
