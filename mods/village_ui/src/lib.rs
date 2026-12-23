//! Village UI: the village_life datapack's village panel and village offer as Horizon screens.
//! Ringing a village bell (or the "Open village" key, J) opens the panel: a header with a villager,
//! the village's name, level and progress to the next level, then tabs for the overview, the
//! waiting work, the jobs, the trades, the request and the level roadmap. When villagers form a new village, the offer
//! opens with a compass to the proposed bell spot.
//!
//! The datapack stays the owner of every village. For a player tagged `vl.modui` (this mod's
//! hello), its panel and offer functions write one compact view into storage `village_life:ui`
//! and leave a code in `vl.uiopen` instead of showing a dialog. The server half polls that score,
//! reads the view with one `data get` and sends it to the client. A button sets the `vl.act`
//! trigger score a dialog button would set; the datapack's own tick does the work in that tick.
//! The level, job and request table comes from the datapack generator, so both read one list.
use mod_api::{
    ClientHost, ClientModifiers, ClientTickPreEvent, Compound, DrawContext, Flow, GuiEntity,
    GuiEntityLook, GuiEntityView, Hooks, KeyConflictContext, KeyRegistration, PayloadCodec,
    PayloadId, PlayerLoggedInEvent, Registrar, RegistrationContext,
    ScreenMouseButtonPressedPreEvent, ScreenMouseScrolledPreEvent, ScreenRenderPostEvent,
    ServerHost, ServerTickEvent, ServerTickPhase, Tag, ToClient, ToServer, VarInt,
};
use std::sync::{Mutex, OnceLock};

#[allow(dead_code)]
mod table {
    include!("table.generated.rs");
}
use table::*;

/// The mod's id, which names its screen and its key.
const ID: &str = "village_ui";
const OPEN_MAPPING: &str = "open";

// ------------------------------------------------------------------ wire --

/// Client to server.
#[derive(PayloadCodec, Clone, Copy)]
struct Act {
    kind: VarInt,
    arg: VarInt,
}

/// The client has the mod: tag the player `vl.modui`.
const ACT_HELLO: i32 = 0;
/// Set the player's `vl.act` trigger to `arg`, as a dialog button does.
const ACT_TRIGGER: i32 = 1;

/// Server to client: a `vl.uiopen` code and, for a view, the view's SNBT.
#[derive(PayloadCodec)]
struct State {
    code: VarInt,
    view: String,
}

static ACT: OnceLock<ToServer<Act>> = OnceLock::new();
static STATE: OnceLock<ToClient<State>> = OnceLock::new();
/// Acts that arrived, by player UUID. The payload handler only queues them.
static QUEUE: Mutex<Vec<(u128, Act)>> = Mutex::new(Vec::new());
/// Players whose client said hello: only they get views, so only they are polled.
static MODUI: Mutex<Vec<u128>> = Mutex::new(Vec::new());

// ----------------------------------------------------------------- codes --

/// A job's codes are JOB_BASE + JOB_STRIDE * job + one of these.
const JOB_STRIDE: i32 = 10;
const JOB_AUTO: i32 = 0;
const JOB_OFF: i32 = 1;
const JOB_LESS: i32 = 2;
const JOB_MORE: i32 = 3;
const JOB_LOCATE: i32 = 4;
const JOB_FOCUS: i32 = 5;
const JOB_ROUTE: i32 = 6;
const JOB_UNROUTE: i32 = 7;

/// BULK_BASE + trade trades this many times; BULK_BASE + BULK_MAX + trade as often as the goods
/// allow, up to MAX_TRADES.
const BULK_TIMES: i32 = 5;
const BULK_MAX: i32 = 100;
const MAX_TRADES: i32 = 64;

/// The view's `msg`: how the last management action or trade went.
const MSG_TRADED: i32 = 1;
/// The offer rotated out, or the goods at hand are not those the *Max* preview showed.
const MSG_GONE: i32 = 2;
const MSG_SHORT: i32 = 3;
const MSG_UPDATED: i32 = 4;
const MSG_SITE: i32 = 5;
const MSG_FIXED: i32 = 6;

fn job_code(job: usize, offset: i32) -> i32 {
    JOB_BASE + JOB_STRIDE * job as i32 + offset
}

/// The job and the offset of a job code.
fn job_of(code: i32) -> Option<(usize, i32)> {
    let at = code.checked_sub(JOB_BASE).filter(|a| *a >= 0)?;
    let (job, offset) = ((at / JOB_STRIDE) as usize, at % JOB_STRIDE);
    (job < JOBS.len() && offset <= JOB_UNROUTE).then_some((job, offset))
}

/// The trade of a trade code, and how often it asks to trade (None: as often as possible).
fn trade_of(code: i32) -> Option<(usize, Option<i32>)> {
    [(TRADE_BASE, Some(1)), (BULK_BASE, Some(BULK_TIMES)), (BULK_BASE + BULK_MAX, None)]
        .into_iter()
        .find_map(|(base, times)| index_in(code, base, TRADES.len()).map(|i| (i, times)))
}

fn index_in(code: i32, base: i32, len: usize) -> Option<usize> {
    (code >= base && code < base + len as i32).then(|| (code - base) as usize)
}

/// Whether the server half accepts this code from a client.
fn is_button(code: i32) -> bool {
    (ACT_COLLECT..=ACT_TRADES).contains(&code)
        || [ACT_BORDER, ACT_DECOR, ACT_UNMARK, ACT_STORAGE, ACT_EXCLUDE].contains(&code)
        || job_of(code).is_some()
        || trade_of(code).is_some()
        || index_in(code, SPEC_BASE, SPECIALTIES.len()).is_some()
}

// ---------------------------------------------------------------- server --

/// A UUID as commands take it (8-4-4-4-12 hex digits): the player as a target and score holder.
fn uuid_text(u: u128) -> String {
    let h = format!("{u:032x}");
    format!("{}-{}-{}-{}-{}", &h[0..8], &h[8..12], &h[12..16], &h[16..20], &h[20..])
}

fn run(host: &mut dyn ServerHost, line: &str) -> bool {
    host.commands().run_command(line)
}

/// Runs `read` with command feedback on: `scoreboard players get` and `data get` print their
/// values only while the world sends it. The rule is set back in the same tick.
fn with_feedback<R>(host: &mut dyn ServerHost, read: impl FnOnce(&mut dyn ServerHost) -> R) -> R {
    let rule = host.commands().run_command_with_output("gamerule send_command_feedback");
    let was_on = rule.feedback.iter().any(|l| l.contains("true"));
    if !was_on {
        run(host, "gamerule send_command_feedback true");
    }
    let out = read(host);
    if !was_on {
        run(host, "gamerule send_command_feedback false");
    }
    out
}

fn score(host: &mut dyn ServerHost, who: &str, objective: &str) -> Option<i32> {
    let out = host.commands().run_command_with_output(&format!("scoreboard players get {who} {objective}"));
    let line = out.feedback.first().filter(|_| out.success)?;
    line.split(" has ").nth(1)?.split(' ').next()?.parse().ok()
}

/// The SNBT `data get` prints after "has the following contents: ". One line keeps at most 4096
/// bytes (`MAX_FEEDBACK_LINE_BYTES`); the tests hold the longest view below that.
fn data_get_raw(host: &mut dyn ServerHost, target: &str) -> Option<String> {
    let out = host.commands().run_command_with_output(&format!("data get {target}"));
    if !out.success {
        return None;
    }
    let line = out.feedback.join("");
    let rest = &line[line.find("has the following")?..];
    Some(rest[rest.find(": ")? + 2..].to_owned())
}

fn act(host: &mut dyn ServerHost, who: &str, a: Act) {
    match (a.kind.0, a.arg.0) {
        (ACT_HELLO, _) => {
            run(host, &format!("tag {who} add vl.modui"));
        }
        (ACT_TRIGGER, code) if is_button(code) => {
            run(host, &format!("scoreboard players set {who} vl.act {code}"));
        }
        _ => {}
    }
}

/// Reads the code and the view of every player whose `vl.uiopen` is set, and clears it.
fn read_views(host: &mut dyn ServerHost, players: &[u128]) -> Vec<(u128, State)> {
    with_feedback(host, |host| {
        let mut out = Vec::new();
        for &uuid in players {
            let who = uuid_text(uuid);
            let Some(code) = score(host, &who, "vl.uiopen").filter(|c| *c > 0) else { continue };
            run(host, &format!("scoreboard players set {who} vl.uiopen 0"));
            let view = if code == UI_PANEL || code == UI_PROPOSAL {
                score(host, &who, "vl.pid")
                    .and_then(|pid| data_get_raw(host, &format!("storage {UI_STORAGE} p{pid}")))
                    .unwrap_or_default()
            } else {
                String::new()
            };
            out.push((uuid, State { code: VarInt(code), view }));
        }
        out
    })
}

// ------------------------------------------------------------------ snbt --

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
    fn get(&self, field: &str) -> Option<&Nbt> {
        match self {
            Nbt::Compound(fields) => fields.iter().find(|(k, _)| k == field).map(|(_, v)| v),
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
                    let name = self.string()?;
                    if !self.eat(b':') {
                        return None;
                    }
                    fields.push((name, self.value()?));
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

// ------------------------------------------------------------------ view --

/// How the village runs one job.
#[derive(Clone, Copy, Debug, PartialEq, Default)]
struct Plan {
    /// The most villagers the job may have. None: no limit.
    limit: Option<i32>,
    /// The favoured item, index + 1 into the job's goods, or 0.
    focus: i32,
    /// Rolls the village adds per worker and day.
    bonus: i32,
    /// The goods go to a container the player chose.
    routed: bool,
}

/// A village as the panel shows it (`panel/mod` in the datapack).
#[derive(Clone, Debug, PartialEq)]
struct Panel {
    name: String,
    level: i32,
    villagers: i32,
    workers: i32,
    homeless: i32,
    radius: i32,
    days: i32,
    /// Request index + 1, or 0.
    req: i32,
    have: i32,
    done: i32,
    /// Days since the last wandering trader.
    trader_days: i32,
    /// Guard Villagers' guards within the reach: not counted as villagers.
    guards: i32,
    /// A chest or barrel by the bell takes the collected work.
    store: bool,
    /// The filled slots, and all slots.
    store_used: i32,
    store_slots: i32,
    /// Stacks the last collect put into the storehouse and dropped at the player's feet.
    stored: i32,
    dropped: i32,
    bell: [i32; 3],
    /// Villagers per job, in `JOBS` order.
    counts: Vec<i32>,
    /// The specialty, an index into SPECIALTIES.
    spec: usize,
    /// One bit per building whose benefit the village has.
    built: i32,
    /// Days until the trades change.
    refresh: i32,
    /// How the last management action or trade went (MSG_*), and how often it traded.
    msg: i32,
    paid: i32,
    /// Per job, in `JOBS` order. None: the pack has no job controls for this table.
    plans: Option<Vec<Plan>>,
    /// Per trade, the units of its price in the sack and inventory, or -1 when it is not offered.
    /// None: the pack's trades are not this table's.
    stock: Option<Vec<i32>>,
}

/// A village offer (`proposal/mod` in the datapack).
#[derive(Clone, Debug, PartialEq)]
struct Offer {
    /// 1 a new bell post, 2 a bell the villagers use, 3 no spot found.
    kind: i32,
    villagers: i32,
    radius: i32,
    dist: i32,
    dir: String,
    spot: [i32; 3],
    /// The post's style, index + 1 into STYLES.
    style: i32,
}

fn int_of(n: &Nbt, field: &str) -> i32 {
    n.get(field).and_then(Nbt::int).unwrap_or(0)
}

/// The fields of compound `field`, when they are exactly `keys`. Trades and jobs go to the server
/// by index, so another set means another table: the caller must not offer the controls.
fn exact(n: &Nbt, field: &str, keys: impl ExactSizeIterator<Item = String>) -> Option<Vec<i32>> {
    let c = n.get(field)?;
    if !matches!(c, Nbt::Compound(fields) if fields.len() == keys.len()) {
        return None;
    }
    keys.map(|k| c.get(&k).and_then(Nbt::int)).collect()
}

fn parse_plans(n: &Nbt) -> Option<Vec<Plan>> {
    let of = |field: &str| exact(n, field, JOBS.iter().map(|j| j.id.to_owned()));
    let (limits, focus, bonus, route) = (of("l")?, of("f")?, of("b")?, of("route")?);
    Some(
        (0..JOBS.len())
            .map(|j| Plan { limit: (limits[j] > 0).then(|| limits[j] - 1), focus: focus[j], bonus: bonus[j], routed: route[j] > 0 })
            .collect(),
    )
}

fn parse_panel(s: &str) -> Option<Panel> {
    let n = parse_snbt(s)?;
    Some(Panel {
        name: n.get("name").and_then(Nbt::text).unwrap_or("Village").to_owned(),
        level: int_of(&n, "level").clamp(1, LEVELS.len() as i32),
        villagers: int_of(&n, "villagers"),
        workers: int_of(&n, "workers"),
        homeless: int_of(&n, "homeless"),
        radius: int_of(&n, "r"),
        days: int_of(&n, "days"),
        req: int_of(&n, "req"),
        have: int_of(&n, "have"),
        done: int_of(&n, "done"),
        trader_days: int_of(&n, "tr"),
        guards: int_of(&n, "g"),
        store: int_of(&n, "st") > 0,
        store_used: int_of(&n, "su"),
        store_slots: n.get("cap").and_then(Nbt::int).unwrap_or(STOREHOUSE_SLOTS),
        stored: int_of(&n, "cs"),
        dropped: int_of(&n, "cd"),
        bell: [int_of(&n, "x"), int_of(&n, "y"), int_of(&n, "z")],
        counts: JOBS.iter().map(|j| n.get("c").map_or(0, |c| int_of(c, j.id))).collect(),
        spec: int_of(&n, "spec").max(0) as usize,
        built: int_of(&n, "mask"),
        refresh: int_of(&n, "refresh"),
        msg: int_of(&n, "msg"),
        paid: int_of(&n, "paid"),
        plans: (int_of(&n, "table") == TABLE).then(|| parse_plans(&n)).flatten(),
        stock: (int_of(&n, "table") == TABLE).then(|| exact(&n, "t", (0..TRADES.len()).map(|i| format!("t{i}")))).flatten(),
    })
}

fn parse_offer(s: &str) -> Option<Offer> {
    let n = parse_snbt(s)?;
    Some(Offer {
        kind: int_of(&n, "kind"),
        villagers: int_of(&n, "n"),
        radius: int_of(&n, "r"),
        dist: int_of(&n, "dist"),
        dir: n.get("dir").and_then(Nbt::text).unwrap_or("").to_owned(),
        spot: [int_of(&n, "x"), int_of(&n, "y"), int_of(&n, "z")],
        style: int_of(&n, "style"),
    })
}

impl Offer {
    /// How the offer names the post it would build.
    fn style_label(&self) -> &'static str {
        STYLES.get((self.style - 1).max(0) as usize).copied().unwrap_or(STYLES[0])
    }
}

impl Panel {
    fn level_data(&self) -> &'static Level {
        &LEVELS[(self.level - 1) as usize]
    }
    fn next_level(&self) -> Option<&'static Level> {
        LEVELS.get(self.level as usize)
    }
    fn request(&self) -> Option<&'static Request> {
        (self.req > 0).then(|| REQUESTS.get(self.req as usize - 1)).flatten()
    }
    fn plan(&self, job: usize) -> Plan {
        self.plans.as_ref().and_then(|p| p.get(job)).copied().unwrap_or_default()
    }
    /// Loot rolls of one worker a day.
    fn per_worker(&self, job: usize) -> i32 {
        self.level_data().per_day + self.plan(job).bonus
    }
    /// Loot rolls a job would bring for `days` days without the datapack's cap.
    fn uncapped_rolls(&self, job: usize, days: i32) -> i32 {
        let staff = self.plan(job).limit.map_or(self.counts[job], |cap| cap.min(self.counts[job]));
        staff * days * self.per_worker(job)
    }
    /// Loot rolls a job brings for `days` days (the datapack caps each job's rolls).
    fn rolls(&self, job: usize, days: i32) -> i32 {
        self.uncapped_rolls(job, days).min(MAX_ROLLS_PER_JOB)
    }
    fn can_collect(&self) -> bool {
        self.days > 0 && (0..JOBS.len()).any(|j| self.rolls(j, 1) > 0)
    }
    fn same_village(&self, other: &Panel) -> bool {
        self.name == other.name && self.bell == other.bell
    }
    /// The trades on offer: (index, units of the price at hand).
    fn offers(&self) -> Vec<(usize, i32)> {
        let stock = self.stock.iter().flatten().copied().enumerate();
        stock.filter(|&(i, have)| have >= 0 && TRADES[i].level <= self.level).collect()
    }
    /// The job most villagers have, for the header's villager.
    fn main_job(&self) -> Option<usize> {
        (0..JOBS.len()).filter(|&j| self.counts[j] > 0).max_by_key(|&j| (self.counts[j], usize::MAX - j))
    }
}

/// What a job can bring at a village level. The original goods keep their index at every level.
fn goods_at(level: i32, job: usize) -> &'static [Good] {
    YIELDS.get((level - 1).max(0) as usize).and_then(|jobs| jobs.get(job)).copied().unwrap_or(JOBS[job].goods)
}

/// The chance (0 to 1) that one roll brings `goods[i]`. The focus doubles its item's weight.
fn chance(goods: &[Good], i: usize, focus: i32) -> f32 {
    let weight = |k: usize| goods[k].weight * if focus == k as i32 + 1 { 2 } else { 1 };
    let total: i32 = (0..goods.len()).map(weight).sum();
    if total > 0 { weight(i) as f32 / total as f32 } else { 0.0 }
}

/// The units of `goods[i]` that `rolls` rolls bring on average.
fn expected(goods: &[Good], i: usize, focus: i32, rolls: i32) -> f32 {
    chance(goods, i, focus) * rolls as f32 * (goods[i].min + goods[i].max) as f32 / 2.0
}

fn percent(chance: f32) -> String {
    let p = chance * 100.0;
    if p > 0.0 && p < 1.0 { "<1%".to_owned() } else { format!("{}%", p.round() as i32) }
}

fn units(n: f32) -> String {
    if n < 9.95 { format!("{n:.1}") } else { format!("{}", n.round() as i32) }
}

fn amount(g: &Good) -> String {
    if g.min == g.max { g.min.to_string() } else { format!("{}–{}", g.min, g.max) }
}

fn good_name(g: &Good) -> String {
    if g.enchanted { format!("enchanted {}", words(g.item)) } else { words(g.item) }
}

fn good_icon(g: &Good) -> &'static str {
    if g.enchanted && g.item == "book" { "enchanted_book" } else { g.item }
}

/// What `times` trades cost and bring.
fn deal(t: &Trade, times: i32) -> String {
    format!("{}× {} → {}× {}", t.cost * times, words(t.give), t.amount * times, words(t.get))
}

/// How often `have` units pay for a trade in one go.
fn affordable(t: &Trade, have: i32) -> i32 {
    if t.cost > 0 { (have / t.cost).clamp(0, MAX_TRADES) } else { 0 }
}

#[derive(Clone, Copy, PartialEq, Debug)]
enum Tab {
    Overview,
    Work,
    Jobs,
    Trades,
    Request,
    Levels,
}

const TABS: [(Tab, &str); 6] = [
    (Tab::Overview, "Overview"),
    (Tab::Work, "Work"),
    (Tab::Jobs, "Jobs"),
    (Tab::Trades, "Trades"),
    (Tab::Request, "Request"),
    (Tab::Levels, "Levels"),
];

/// The row a player picked in a tab.
#[derive(Clone, Copy, PartialEq, Debug, Default)]
struct Pick {
    /// The job whose details are open.
    job: Option<usize>,
    /// The trade whose amounts are open. None: the first one on offer.
    trade: Option<usize>,
}

#[derive(Clone, Copy, PartialEq, Debug)]
enum Click {
    Tab(Tab),
    /// Opens or closes a job's details.
    Job(usize),
    Trade(usize),
    Confirm,
    Cancel,
    Act(i32),
    Close,
}

#[derive(Clone, Copy, PartialEq, Debug)]
enum Screen {
    Panel,
    Offer,
}

/// The client's copy of the view, and what the player picked.
struct View {
    screen: Screen,
    panel: Option<Panel>,
    offer: Option<Offer>,
    tab: Tab,
    pick: Pick,
    scroll: f32,
    /// The scrolled area and its content height at the last draw.
    area: [f32; 4],
    content_h: f32,
    /// Clickable regions of the last draw.
    hits: Vec<([f32; 4], Click)>,
    /// Acts waiting for the next client tick, which may send (the screen hooks may not).
    outbox: Vec<Click>,
    greeted: bool,
    /// A local choice only. A new server view invalidates the question.
    confirm: Option<i32>,
    /// The act sent last, until the server answers.
    pending: Option<i32>,
    /// Client ticks since that act.
    waited: u32,
    /// The result of the last action, its colour, and the frames left to show it.
    notice: Option<(String, u32, u32)>,
    /// Frames since the screen opened, for the fade in.
    frames: u32,
}

static VIEW: Mutex<Option<View>> = Mutex::new(None);

fn with_view<R>(f: impl FnOnce(&mut View) -> R) -> R {
    let mut guard = VIEW.lock().unwrap();
    let view = guard.get_or_insert_with(|| View {
        screen: Screen::Panel,
        panel: None,
        offer: None,
        tab: Tab::Overview,
        pick: Pick::default(),
        scroll: 0.0,
        area: [0.0; 4],
        content_h: 0.0,
        hits: Vec::new(),
        outbox: Vec::new(),
        greeted: false,
        confirm: None,
        pending: None,
        waited: 0,
        notice: None,
        frames: 0,
    });
    f(view)
}

/// Frames a result stays in the header (about four seconds at 60 fps).
const NOTICE_FRAMES: u32 = 240;
/// Client ticks to wait for an answer before the buttons work again (five seconds).
const ANSWER_TICKS: u32 = 100;

fn plural(n: i32, one: &str, many: &str) -> String {
    format!("{n} {}", if n == 1 { one } else { many })
}

/// What a management action or a trade did, from the view's `msg`.
fn describe_managed(code: i32, after: &Panel) -> Option<(String, u32)> {
    let job = job_of(code);
    let trade = trade_of(code).map(|(i, times)| (&TRADES[i], times));
    let spec = index_in(code, SPEC_BASE, SPECIALTIES.len());
    let site = [ACT_DECOR, ACT_UNMARK, ACT_STORAGE, ACT_EXCLUDE].contains(&code);
    if job.is_none() && trade.is_none() && spec.is_none() && !site {
        return None;
    }
    Some(match (after.msg, trade) {
        (MSG_TRADED, Some((t, times))) => match times.filter(|n| after.paid < *n) {
            Some(n) => (format!("Traded {} of {n} times: {}", after.paid, deal(t, after.paid)), GOLD),
            None => (format!("Traded {}", deal(t, after.paid)), GREEN_TEXT),
        },
        (MSG_GONE, _) => ("The offer or your goods changed. Check the amounts again.".to_owned(), RED_TEXT),
        (MSG_SHORT, Some((t, _))) => (format!("Not enough {}: one trade takes {}", words(t.give), t.cost), RED_TEXT),
        (MSG_SHORT, None) => ("Not enough goods".to_owned(), RED_TEXT),
        (MSG_UPDATED, _) => {
            let text = match (job, spec) {
                (Some((j, offset)), _) => {
                    let (label, plan) = (JOBS[j].label, after.plan(j));
                    match offset {
                        JOB_FOCUS => match goods_at(after.level, j).get((plan.focus - 1).max(0) as usize).filter(|_| plan.focus > 0) {
                            Some(g) => format!("{label} focus: {}", good_name(g)),
                            None => format!("{label}: no focus"),
                        },
                        JOB_ROUTE => format!("{label} goods go to this container"),
                        JOB_UNROUTE => format!("{label} goods go the usual way"),
                        _ => match plan.limit {
                            None => format!("{label}: no limit"),
                            Some(0) => format!("{label}: off"),
                            Some(n) => format!("{label}: limit {n}"),
                        },
                    }
                }
                (_, Some(s)) => format!("Specialty: {}", SPECIALTIES[s]),
                _ => match code {
                    ACT_DECOR => "Marked as decorative".to_owned(),
                    ACT_UNMARK => "No longer decorative".to_owned(),
                    ACT_STORAGE => "Shared storage uses this container".to_owned(),
                    _ => "Shared storage leaves this container alone".to_owned(),
                },
            };
            (text, GREEN_TEXT)
        }
        (MSG_SITE, _) => {
            let text = match code {
                ACT_DECOR => "Stand on a workstation first",
                ACT_UNMARK => "Stand on a decorative workstation first",
                _ => "Stand on a chest or barrel first",
            };
            (text.to_owned(), RED_TEXT)
        }
        (MSG_FIXED, _) => ("Already traded or reserved: this cannot change".to_owned(), RED_TEXT),
        _ => return None,
    })
}

/// What a state means after the act the player sent: the line the header shows, and its colour.
fn describe(pending: Option<i32>, before: Option<&Panel>, code: i32, panel: Option<&Panel>) -> Option<(String, u32)> {
    if let Some((_, text)) = NOTES.iter().find(|(c, _)| *c == code) {
        return Some(((*text).to_owned(), RED_TEXT));
    }
    let after = panel?;
    if let Some(b) = before.filter(|b| b.same_village(after))
        && after.level > b.level
    {
        return Some((format!("{} grew into a {}!", after.name, after.level_data().label), GOLD));
    }
    match pending? {
        ACT_COLLECT => {
            let days = before.map_or(0, |b| b.days);
            if days == 0 || after.days != 0 {
                return Some(("Nothing to collect yet".to_owned(), DIM));
            }
            let done = format!("Collected {} of work", plural(days, "day", "days"));
            Some(match (after.stored, after.dropped) {
                (0, _) => (format!("{done}: the goods are at your feet"), GREEN_TEXT),
                (s, 0) => (format!("{done}: {} in the storehouse", plural(s, "stack", "stacks")), GREEN_TEXT),
                (s, d) => (format!("{done}: {s} in the storehouse; it is full, {d} at your feet"), GOLD),
            })
        }
        ACT_DELIVER => {
            let b = before?;
            let r = b.request()?;
            Some(if after.done > b.done {
                (format!("Delivered {}: {} emeralds", r.label, r.emeralds), GREEN_TEXT)
            } else {
                (format!("Available: {} of {}", after.have, r.count), RED_TEXT)
            })
        }
        ACT_BUILD | ACT_STAND | ACT_ADOPT => Some((format!("{} is founded. Ring its bell to open this panel.", after.name), GOLD)),
        code => describe_managed(code, after),
    }
}

/// Applies a state from the server. Returns whether the screen should open or close.
/// The tab, the picked rows and the scroll stay while the panel shows the same village.
fn apply_state(view: &mut View, code: i32, raw: &str) -> Option<bool> {
    view.confirm = None;
    view.hits.clear();
    let pending = view.pending.take();
    let before = view.panel.clone();
    let mut open = None;
    let mut same_view = false;
    if code == UI_PANEL {
        view.panel = parse_panel(raw);
        same_view = before.as_ref().zip(view.panel.as_ref()).is_some_and(|(b, p)| b.same_village(p));
        if view.screen != Screen::Panel || !same_view {
            view.tab = Tab::Overview;
            view.pick = Pick::default();
            view.scroll = 0.0;
        }
        view.screen = Screen::Panel;
        open = Some(true);
    } else if code == UI_PROPOSAL {
        view.offer = parse_offer(raw);
        view.screen = Screen::Offer;
        open = Some(true);
    } else if code == UI_DONE {
        open = Some(false);
    }
    let text = describe(pending, if same_view || pending.is_some() { before.as_ref() } else { None }, code, view.panel.as_ref().filter(|_| code == UI_PANEL));
    let text = text.or_else(|| (pending == Some(ACT_ANOTHER) && code == UI_PROPOSAL).then(|| ("Here is the next best spot".to_owned(), GOLD)));
    if let Some((t, colour)) = text {
        view.notice = Some((t, colour, NOTICE_FRAMES));
    }
    open
}

// ---------------------------------------------------------------- layout --

const WINDOW_TOP: u32 = 0xF4222836;
const WINDOW_BOTTOM: u32 = 0xF4141720;
const EDGE: u32 = 0x40FFFFFF;
const LINE: u32 = 0x1EFFFFFF;
const CARD: u32 = 0x12FFFFFF;
const CARD_HOVER: u32 = 0x22FFFFFF;
const TRACK: u32 = 0x30FFFFFF;
const GOLD: u32 = 0xFFF5C451;
const GOLD_SOFT: u32 = 0xFFFFE3A3;
const GOLD_BG: u32 = 0x40F5C451;
const GREEN: u32 = 0xFF2F9E55;
const GREEN_HOVER: u32 = 0xFF3DBA68;
const GREEN_TEXT: u32 = 0xFF8BE6A8;
const RED_TEXT: u32 = 0xFFFF9A8F;
const TEXT: u32 = 0xFFFFFFFF;
const DIM: u32 = 0xFFB7BDC9;
const FAINT: u32 = 0xFF767D8A;

const HEADER_H: f32 = 50.0;
const TABS_H: f32 = 18.0;
const FOOTER_H: f32 = 24.0;
const PAD: f32 = 8.0;
/// One row of the level roadmap: four fit the smallest window without scrolling.
const LEVEL_ROW_H: f32 = 31.0;

/// The window, centred, from the GUI size.
fn window([w, h]: [f32; 2]) -> [f32; 4] {
    let ww = (w - 16.0).min(440.0).max(200.0);
    let wh = (h - 12.0).min(300.0).max(150.0);
    [((w - ww) / 2.0).floor(), ((h - wh) / 2.0).floor(), ww, wh]
}

fn inside([x, y]: [f32; 2], [rx, ry, rw, rh]: [f32; 4]) -> bool {
    x >= rx && x < rx + rw && y >= ry && y < ry + rh
}

/// The drawing of one frame: what the mouse is over, what can be clicked, what the strip says.
struct Ui<'a> {
    host: &'a dyn ClientHost,
    mouse: [f32; 2],
    /// The scrolled area: hits below or above it do not count.
    clip: Option<[f32; 4]>,
    hits: Vec<([f32; 4], Click)>,
    strip: Option<(Option<&'static str>, String, String)>,
    /// The job the mouse is over, for the header's villager.
    job: Option<usize>,
    busy: bool,
    /// The tab bar had no room: the footer takes the result line, or the panel's buttons.
    foot_notice: Option<(String, u32)>,
    foot_pills: bool,
}

impl Ui<'_> {
    fn hover(&self, r: [f32; 4]) -> bool {
        inside(self.mouse, r) && self.clip.is_none_or(|c| inside(self.mouse, c))
    }
    fn hint(&mut self, r: [f32; 4], icon: Option<&'static str>, head: impl Into<String>, line: impl Into<String>) -> bool {
        let hover = self.hover(r);
        if hover {
            self.strip = Some((icon, head.into(), line.into()));
        }
        hover
    }
    /// Makes the visible part of `r` clickable.
    fn hit(&mut self, r: [f32; 4], click: Click) {
        let [x, y, w, h] = r;
        let [cx, cy, cw, ch] = self.clip.unwrap_or(r);
        let (left, top) = (x.max(cx), y.max(cy));
        let (right, bottom) = ((x + w).min(cx + cw), (y + h).min(cy + ch));
        if right > left && bottom > top {
            self.hits.push(([left, top, right - left, bottom - top], click));
        }
    }
}

/// A rectangle with its corner pixels cut: the rounded look of Horizon's own panels.
fn rounded(d: &mut dyn DrawContext, [x, y, w, h]: [f32; 4], c: u32) {
    if w < 2.0 || h < 2.0 {
        return;
    }
    d.fill([x + 1.0, y, w - 2.0, h], c);
    d.fill([x, y + 1.0, 1.0, h - 2.0], c);
    d.fill([x + w - 1.0, y + 1.0, 1.0, h - 2.0], c);
}

fn outline(d: &mut dyn DrawContext, [x, y, w, h]: [f32; 4], c: u32) {
    d.fill([x + 1.0, y, w - 2.0, 1.0], c);
    d.fill([x + 1.0, y + h - 1.0, w - 2.0, 1.0], c);
    d.fill([x, y + 1.0, 1.0, h - 2.0], c);
    d.fill([x + w - 1.0, y + 1.0, 1.0, h - 2.0], c);
}

fn card(d: &mut dyn DrawContext, r: [f32; 4], hover: bool) {
    rounded(d, r, if hover { CARD_HOVER } else { CARD });
    outline(d, r, LINE);
}

/// A progress bar: `value` of `target`, 3 px tall.
fn bar(d: &mut dyn DrawContext, [x, y, w, h]: [f32; 4], value: i32, target: i32, colour: u32) {
    rounded(d, [x, y, w, h], TRACK);
    let frac = if target <= 0 { 1.0 } else { (value as f32 / target as f32).clamp(0.0, 1.0) };
    if frac > 0.0 {
        rounded(d, [x, y, (w * frac).max(2.0), h], colour);
    }
}

fn item(d: &mut dyn DrawContext, host: &dyn ClientHost, id: &str, at: [f32; 2], size: f32) {
    let found = mod_api::Identifier::from_parts("minecraft", id).ok().and_then(|i| host.item_key(&i));
    if let Some(found) = found {
        d.item(found, at, size);
    }
}

/// Text cut to `width` GUI pixels, with "…" when cut.
fn fit(d: &dyn DrawContext, text: &str, width: f32) -> String {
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

/// Words broken into lines of at most `width` GUI pixels.
fn wrap(d: &dyn DrawContext, text: &str, width: f32) -> Vec<String> {
    let mut lines = Vec::new();
    let mut line = String::new();
    for word in text.split(' ') {
        let candidate = if line.is_empty() { word.to_owned() } else { format!("{line} {word}") };
        if d.text_width(&candidate) > width && !line.is_empty() {
            lines.push(std::mem::replace(&mut line, word.to_owned()));
        } else {
            line = candidate;
        }
    }
    if !line.is_empty() {
        lines.push(line);
    }
    lines
}

/// Draws wrapped text; returns the height it took.
fn paragraph(d: &mut dyn DrawContext, text: &str, [x, y]: [f32; 2], width: f32, colour: u32) -> f32 {
    let lines = wrap(d, text, width);
    for (k, l) in lines.iter().enumerate() {
        d.text(l, [x, y + k as f32 * 10.0], colour, true);
    }
    lines.len() as f32 * 10.0
}

fn text_right(d: &mut dyn DrawContext, text: &str, [right, y]: [f32; 2], colour: u32) {
    let w = d.text_width(text);
    d.text(text, [right - w, y], colour, true);
}

fn text_centre(d: &mut dyn DrawContext, text: &str, [x, y, w, _]: [f32; 4], dy: f32, colour: u32) {
    let tw = d.text_width(text);
    d.text(text, [x + ((w - tw) / 2.0).floor(), y + dy], colour, true);
}

#[derive(Clone, Copy, PartialEq)]
enum Style {
    Primary,
    Secondary,
    Quiet,
    /// The choice in force: shown, not clickable.
    Current,
    Disabled,
}

/// A button. A click is recorded only when it can act.
fn button(d: &mut dyn DrawContext, ui: &mut Ui, r: [f32; 4], label: &str, style: Style, click: Click, hint: Option<&str>) {
    let style = if ui.busy && matches!(click, Click::Act(_)) && style != Style::Current { Style::Disabled } else { style };
    let live = !matches!(style, Style::Disabled | Style::Current);
    let hover = ui.hover(r) && live;
    let (fill, edge, colour) = match style {
        Style::Primary => (if hover { GREEN_HOVER } else { GREEN }, 0x50FFFFFF, TEXT),
        Style::Secondary => (if hover { 0x38FFFFFF } else { 0x20FFFFFF }, EDGE, TEXT),
        Style::Quiet => (if hover { 0x24FFFFFF } else { 0x00000000 }, LINE, DIM),
        Style::Current => (GOLD_BG, 0x60F5C451, GOLD_SOFT),
        Style::Disabled => (0x10FFFFFF, LINE, FAINT),
    };
    rounded(d, r, fill);
    outline(d, r, edge);
    if style == Style::Primary {
        // A lighter top edge, as Horizon's buttons have.
        d.fill([r[0] + 1.0, r[1] + 1.0, r[2] - 2.0, 1.0], 0x30FFFFFF);
    }
    let shown = fit(d, label, r[2] - 8.0);
    text_centre(d, &shown, r, ((r[3] - 8.0) / 2.0).floor(), colour);
    if let Some(h) = hint {
        ui.hint(r, None, label.to_owned(), h.to_owned());
    }
    if live {
        ui.hit(r, click);
    }
}

const FLOW_H: f32 = 16.0;

/// Buttons as wide as their labels, on as many lines as the width needs. Returns the height.
fn flow(d: &mut dyn DrawContext, ui: &mut Ui, [x, y0]: [f32; 2], w: f32, buttons: &[(&str, Style, i32, &str)]) -> f32 {
    let gap = 4.0;
    let (mut bx, mut y) = (x, y0);
    for &(label, style, code, hint) in buttons {
        let bw = (d.text_width(label) + 12.0).min(w);
        if bx > x && bx + bw > x + w {
            bx = x;
            y += FLOW_H + gap;
        }
        button(d, ui, [bx, y, bw, FLOW_H], label, style, Click::Act(code), Some(hint));
        bx += bw + gap;
    }
    y + FLOW_H - y0
}

/// A section's title, with a fact at the right. Returns its height.
fn heading(d: &mut dyn DrawContext, title: &str, fact: &str, [x, y]: [f32; 2], w: f32) -> f32 {
    d.text(title, [x, y], DIM, true);
    let shown = fit(d, fact, w - d.text_width(title) - 10.0);
    text_right(d, &shown, [x + w, y], FAINT);
    12.0
}

/// A villager standing in `r`, turned toward the mouse, in the clothes of job `job`.
fn villager(d: &mut dyn DrawContext, ui: &Ui, r: [f32; 4], job: Option<&str>) {
    let mut data = Compound::new();
    data.insert("type".into(), Tag::String("minecraft:plains".into()));
    data.insert("profession".into(), Tag::String(format!("minecraft:{}", job.unwrap_or("none")).as_str().into()));
    data.insert("level".into(), Tag::Int(2));
    let mut root = Compound::new();
    root.insert("VillagerData".into(), Tag::Compound(data));
    let entity = GuiEntity::with_data("minecraft:villager", root);
    let size = r[3] / 2.3;
    let _ = d.entity(&entity, GuiEntityView::new([r[0], r[1], r[0] + r[2], r[1] + r[3]], size, 0.0625, GuiEntityLook::At(ui.mouse)));
}

/// The bearing from the camera to block `at`, in degrees relative to where the player looks
/// (0 ahead, 90 to the right), and the distance in blocks. North ahead without a camera.
fn bearing(host: &dyn ClientHost, at: [i32; 3]) -> (f32, Option<f32>) {
    let Some(cam) = host.camera() else { return (0.0, None) };
    let dx = at[0] as f64 + 0.5 - cam.position[0];
    let dz = at[2] as f64 + 0.5 - cam.position[2];
    // Minecraft's yaw: 0 faces south (+z), 90 west, 180 north.
    let to = (-dx).atan2(dz).to_degrees() as f32;
    (to - cam.yaw, Some(dx.hypot(dz) as f32))
}

fn view_yaw(host: &dyn ClientHost) -> f32 {
    host.camera().map_or(180.0, |c| c.yaw)
}

/// A compass in `r`: the cardinal points as the player faces, and an arrow to the spot.
fn compass(d: &mut dyn DrawContext, host: &dyn ClientHost, r: [f32; 4], spot: [i32; 3]) {
    let c = [r[0] + r[2] / 2.0, r[1] + r[3] / 2.0];
    let radius = r[2].min(r[3]) / 2.0 - 8.0;
    let at = |deg: f32, len: f32| {
        let a = deg.to_radians();
        [c[0] + a.sin() * len, c[1] - a.cos() * len]
    };
    for k in 0..24 {
        let p = at(k as f32 * 15.0, radius);
        let s = if k % 6 == 0 { 2.0 } else { 1.0 };
        d.fill([p[0] - s / 2.0, p[1] - s / 2.0, s, s], 0x50FFFFFF);
    }
    let yaw = view_yaw(host);
    for (label, facing) in [("N", 180.0), ("E", 270.0), ("S", 0.0), ("W", 90.0)] {
        let p = at(facing - yaw, radius + 1.0);
        let w = d.text_width(label);
        d.fill([p[0] - 5.0, p[1] - 5.0, 10.0, 10.0], 0xC0141720);
        d.text(label, [p[0] - w / 2.0 + 0.5, p[1] - 3.5], if label == "N" { RED_TEXT } else { DIM }, true);
    }
    // An arrowhead through the centre, its right half shaded.
    let (rel, _) = bearing(host, spot);
    let len = radius - 10.0;
    let tip = at(rel, len);
    let notch = at(rel + 180.0, len * 0.35);
    let left = at(rel - 150.0, len * 0.75);
    let right = at(rel + 150.0, len * 0.75);
    d.quad([tip, right, notch, left], GOLD);
    d.quad([tip, right, notch, notch], 0xFFC9952E);
}

// ----------------------------------------------------------- panel draw --

fn draw_header(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, [x, y, w, _]: [f32; 4]) {
    let face = [x + PAD, y + PAD - 2.0, 32.0, HEADER_H - PAD - 2.0];
    rounded(d, face, 0x30000000);
    outline(d, face, LINE);
    let job = ui.job.or(p.main_job()).map(|j| JOBS[j].id);
    villager(d, ui, face, job);

    let tx = face[0] + face[2] + 8.0;
    // The name and the level share the room left of the progress block.
    let room = w - (tx - x) - 170.0;
    let full = format!("{} · level {} of {}", p.level_data().label, p.level, LEVELS.len());
    let badge = if d.text_width(&p.name) + d.text_width(&full) + 14.0 <= room { full } else { format!("level {}", p.level) };
    let name = fit(d, &p.name, room - d.text_width(&badge) - 14.0);
    d.text(&name, [tx, y + 9.0], GOLD, true);
    let nw = d.text_width(&name);
    let bw = d.text_width(&badge) + 8.0;
    let br = [tx + nw + 6.0, y + 7.0, bw, 12.0];
    rounded(d, br, GOLD_BG);
    d.text(&badge, [br[0] + 4.0, br[1] + 2.0], GOLD_SOFT, true);

    let (_, dist) = bearing(ui.host, p.bell);
    let mut line = format!("Bell at {} {} {}", p.bell[0], p.bell[1], p.bell[2]);
    if let Some(dist) = dist {
        line += &format!(" · {} m away", dist.round() as i32);
    }
    d.text(&fit(d, &line, room), [tx, y + 22.0], DIM, true);
    let mut people = plural(p.villagers, "villager", "villagers");
    if p.guards > 0 {
        people += &format!(" · {}", plural(p.guards, "guard", "guards"));
    }
    people += &format!(" · reach {} blocks", p.radius);
    d.text(&fit(d, &people, room), [tx, y + 33.0], FAINT, true);

    // Progress to the next level.
    let rx = x + w - PAD - 156.0;
    let block = [rx - 4.0, y + 5.0, 160.0, 38.0];
    match p.next_level() {
        Some(next) => {
            ui.hint(block, None, format!("Next level: {}", next.label), next.unlock.to_owned());
            d.text(&format!("Next: {}", next.label), [rx, y + 7.0], DIM, true);
            let rows = [("Villagers", p.villagers, next.villagers, GREEN_TEXT), ("Requests", p.done, next.requests, GOLD)];
            for (k, (label, value, target, colour)) in rows.into_iter().enumerate() {
                let ry = y + 19.0 + k as f32 * 12.0;
                d.text(label, [rx, ry], FAINT, true);
                let count = format!("{}/{}", value.min(9999), target);
                text_right(d, &count, [rx + 152.0, ry], if value >= target { GREEN_TEXT } else { TEXT });
                bar(d, [rx + 50.0, ry + 3.0, 70.0, 3.0], value, target, colour);
            }
        }
        None => {
            d.text("Highest level", [rx, y + 9.0], GOLD, true);
            d.text("Your villagers give their best.", [rx, y + 21.0], DIM, true);
        }
    }
}

/// Draws the open tab into `r` from `y0` (scrolled); returns the content height.
fn draw_tab(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, tab: Tab, pick: Pick, [x, y0, w, _]: [f32; 4]) -> f32 {
    match tab {
        Tab::Overview => draw_overview(d, ui, p, x, y0, w),
        Tab::Work => draw_work(d, ui, p, x, y0, w),
        Tab::Jobs => draw_jobs(d, ui, p, pick, x, y0, w),
        Tab::Trades => draw_trades(d, ui, p, pick, x, y0, w),
        Tab::Request => draw_request(d, ui, p, x, y0, w),
        Tab::Levels => draw_levels(d, ui, p, x, y0, w),
    }
}

fn draw_overview(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, x: f32, y0: f32, w: f32) -> f32 {
    let stats: [(&'static str, i32, &str, &str); 4] = [
        ("villager_spawn_egg", p.villagers, "Villagers", "Villagers within the reach of the bell."),
        ("iron_pickaxe", p.workers, "At work", "Villagers with a job make goods each in-game day."),
        ("red_bed", p.homeless, "No bed", "Give them beds near the others: a home makes the village grow."),
        ("compass", p.radius, "Reach", "Blocks around the bell. It grows when villagers claim beds further out."),
    ];
    let gap = 6.0;
    let tw = ((w - gap * 3.0) / 4.0).floor();
    for (k, (icon, value, label, about)) in stats.into_iter().enumerate() {
        let r = [x + k as f32 * (tw + gap), y0, tw, 30.0];
        let hover = ui.hint(r, Some(icon), format!("{label}: {value}"), about);
        card(d, r, hover);
        item(d, ui.host, icon, [r[0] + 6.0, r[1] + 7.0], 16.0);
        let warn = label == "No bed" && value > 0;
        d.text(&value.to_string(), [r[0] + 28.0, r[1] + 6.0], if warn { RED_TEXT } else { TEXT }, true);
        d.text(&fit(d, label, tw - 32.0), [r[0] + 28.0, r[1] + 17.0], FAINT, true);
    }

    let mut y = y0 + 38.0;
    d.text("Jobs", [x, y], DIM, true);
    text_right(d, &format!("{} of {} at work", p.workers, p.villagers), [x + w, y], FAINT);
    y += 12.0;
    let about = |j: usize| -> String {
        let job = &JOBS[j];
        let goods: Vec<String> = dedup(job.goods.iter().map(|g| words(g.item))).into_iter().take(5).collect();
        if p.counts[j] > 0 {
            format!("Makes {}… · {} a day", goods.join(", "), plural(p.rolls(j, 1), "roll", "rolls"))
        } else {
            format!("Nobody {} yet. A villager with this job makes {}…", job.work, goods.join(", "))
        }
    };
    // Jobs someone has: a tile each, most villagers first.
    let mut working: Vec<usize> = (0..JOBS.len()).filter(|&j| p.counts[j] > 0).collect();
    working.sort_by_key(|&j| std::cmp::Reverse(p.counts[j]));
    let cols = if w > 380.0 { 4 } else { 3 };
    let cw = ((w - gap * (cols - 1) as f32) / cols as f32).floor();
    for (k, &j) in working.iter().enumerate() {
        let job = &JOBS[j];
        let r = [x + (k % cols) as f32 * (cw + gap), y + (k / cols) as f32 * 24.0, cw, 20.0];
        let hover = ui.hint(r, Some(job.icon), format!("{} · {}", job.label, job.work), about(j));
        if hover {
            ui.job = Some(j);
        }
        card(d, r, hover);
        item(d, ui.host, job.icon, [r[0] + 3.0, r[1] + 2.0], 16.0);
        let count = p.counts[j].to_string();
        let cw_text = d.text_width(&count);
        d.text(&fit(d, job.label, cw - 32.0 - cw_text), [r[0] + 23.0, r[1] + 6.0], TEXT, true);
        text_right(d, &count, [r[0] + cw - 6.0, r[1] + 6.0], GOLD_SOFT);
    }
    y += working.len().div_ceil(cols) as f32 * 24.0;
    // Jobs nobody has yet: small dimmed icons, named on hover.
    let missing: Vec<usize> = (0..JOBS.len()).filter(|&j| p.counts[j] == 0).collect();
    if !missing.is_empty() {
        y += 2.0;
        d.text("Not yet", [x, y + 6.0], FAINT, true);
        let mut cx = x + d.text_width("Not yet") + 8.0;
        for &j in &missing {
            if cx + 20.0 > x + w {
                cx = x + d.text_width("Not yet") + 8.0;
                y += 22.0;
            }
            let job = &JOBS[j];
            let r = [cx, y, 20.0, 20.0];
            let hover = ui.hint(r, Some(job.icon), format!("{} · nobody yet", job.label), about(j));
            if hover {
                ui.job = Some(j);
            }
            card(d, r, hover);
            item(d, ui.host, job.icon, [cx + 2.0, y + 2.0], 16.0);
            if !hover {
                d.fill([cx + 2.0, y + 2.0, 16.0, 16.0], 0x80182030);
            }
            cx += 22.0;
        }
        y += 22.0;
    }
    if p.workers == 0 {
        y += paragraph(d, "Nobody works yet. Put workstations (composter, barrel, smithing table…) near the beds.", [x, y + 2.0], w, DIM) + 2.0;
    }
    y - y0
}

fn words(id: &str) -> String {
    id.replace('_', " ")
}

fn dedup(items: impl Iterator<Item = String>) -> Vec<String> {
    let mut out: Vec<String> = Vec::new();
    for i in items {
        if !out.contains(&i) {
            out.push(i);
        }
    }
    out
}

fn draw_work(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, x: f32, y0: f32, w: f32) -> f32 {
    let lvl = p.level_data();
    let top = [x, y0, w, 58.0];
    card(d, top, false);
    item(d, ui.host, "barrel", [x + 8.0, y0 + 8.0], 16.0);
    d.text("Work waiting", [x + 30.0, y0 + 8.0], TEXT, true);
    let ready = if p.days > 0 { format!("{} of {} ready", plural(p.days, "day", "days"), lvl.max_days) } else { "Nothing ready".to_owned() };
    d.text(&ready, [x + 30.0, y0 + 19.0], if p.days > 0 { GREEN_TEXT } else { FAINT }, true);
    // One pip per day the level lets pile up.
    let taken = 40.0 + d.text_width(&ready).max(d.text_width("Work waiting"));
    let pw = ((w - 10.0 - taken) / lvl.max_days as f32 - 3.0).floor().clamp(2.0, 14.0);
    let px = x + w - 10.0 - lvl.max_days as f32 * (pw + 3.0);
    for k in 0..lvl.max_days {
        let r = [px + k as f32 * (pw + 3.0), y0 + 11.0, pw, 10.0];
        rounded(d, r, if k < p.days { GREEN } else { TRACK });
    }
    let pips = [px, y0 + 8.0, lvl.max_days as f32 * (pw + 3.0), 16.0];
    ui.hint(pips, Some("clock"), format!("Up to {} days pile up at {} level", lvl.max_days, lvl.label), "Work counts in-game days since your last collection. A higher level keeps more.");
    let label = if p.can_collect() {
        format!("Collect {} of work", plural(p.days, "day", "days"))
    } else if p.days > 0 {
        "No eligible workers · days saved".to_owned()
    } else {
        "Nothing to collect yet".to_owned()
    };
    let style = if p.can_collect() { Style::Primary } else { Style::Disabled };
    let goes = "Job routes take priority. Other goods follow your sack and storehouse settings. Overflow drops at your feet.";
    button(d, ui, [x + 8.0, y0 + 34.0, w - 16.0, 18.0], &label, style, Click::Act(ACT_COLLECT), Some(goes));

    // The storehouse by the bell.
    let mut y = y0 + 64.0;
    let line = [x, y, w, 20.0];
    if p.store {
        let full = p.store_used >= p.store_slots;
        ui.hint(line, Some("barrel"), format!("Storehouse: {} of {} slots full", p.store_used, p.store_slots), "The village's shared containers. Collected work goes in while a slot is free.");
        item(d, ui.host, "barrel", [x + 2.0, y + 2.0], 16.0);
        d.text("Storehouse", [x + 22.0, y + 6.0], TEXT, true);
        let used = format!("{}/{} slots", p.store_used, p.store_slots);
        text_right(d, &used, [x + w, y + 6.0], if full { RED_TEXT } else { DIM });
        let bx = x + 26.0 + d.text_width("Storehouse");
        let bw = x + w - 8.0 - d.text_width(&used) - bx;
        bar(d, [bx, y + 9.0, bw, 3.0], p.store_used, p.store_slots, if full { RED_TEXT } else { GREEN });
    } else {
        let about = format!("Put a chest or barrel within {STOREHOUSE_REACH} blocks of the bell: collected work goes into it.");
        ui.hint(line, Some("chest"), "No storehouse", about.clone());
        item(d, ui.host, "chest", [x + 2.0, y + 2.0], 16.0);
        d.text(&fit(d, &about, w - 24.0), [x + 22.0, y + 6.0], FAINT, true);
    }
    y += 26.0;
    let days = p.days.max(1);
    let head = if p.days > 0 { "What will come" } else { "What one day brings" };
    y += heading(d, head, &format!("Base: {} per worker/day", plural(lvl.per_day, "roll", "rolls")), [x, y], w);
    if let Some(next) = p.next_level() {
        let line = format!(
            "At {}: {} per worker a day before bonuses. Up to {} days wait. See Jobs for odds.",
            next.label, plural(next.per_day, "roll", "rolls"), next.max_days
        );
        y += paragraph(d, &line, [x, y], w, FAINT) + 4.0;
    }
    let working: Vec<usize> = (0..JOBS.len()).filter(|&j| p.counts[j] > 0).collect();
    if working.is_empty() {
        y += paragraph(d, "Nobody works yet. Put workstations (composter, barrel, smithing table…) near the beds.", [x, y], w, DIM);
    }
    for j in working {
        y += draw_job_work(d, ui, p, j, days, [x, y], w);
    }
    y - y0
}

/// One job's expected goods: its rolls, then every item with the average it brings.
fn draw_job_work(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, j: usize, days: i32, [x, y0]: [f32; 2], w: f32) -> f32 {
    let job = &JOBS[j];
    let plan = p.plan(j);
    let goods = goods_at(p.level, j);
    let rolls = p.rolls(j, days);
    let capped = p.uncapped_rolls(j, days) >= MAX_ROLLS_PER_JOB;
    let line = [x, y0, w, 18.0];
    let mut about = format!("{} each a day", plural(p.per_worker(j), "roll", "rolls"));
    if plan.bonus > 0 {
        about += &format!(", {} of them from the village's bonuses", plan.bonus);
    }
    if capped {
        about = format!("One job brings at most {MAX_ROLLS_PER_JOB} rolls. Collect sooner: more workers add nothing.");
    }
    if ui.hint(line, Some(job.icon), format!("{} ×{}: {}", job.label, p.counts[j], plural(rolls, "roll", "rolls")), about) {
        ui.job = Some(j);
    }
    item(d, ui.host, job.icon, [x + 2.0, y0 + 1.0], 16.0);
    let name = format!("{} ×{}", job.label, p.counts[j]);
    d.text(&name, [x + 22.0, y0 + 5.0], TEXT, true);
    let mut fact = plural(rolls, "roll", "rolls");
    if capped {
        fact += " (cap)";
    }
    if plan.routed {
        fact += " · own container";
    }
    let shown = fit(d, &fact, w - 32.0 - d.text_width(&name));
    text_right(d, &shown, [x + w, y0 + 5.0], if capped { GOLD } else { GOLD_SOFT });

    let left = x + 22.0;
    let (mut gx, mut y) = (left, y0 + 18.0);
    for (i, g) in goods.iter().enumerate().filter(|(_, g)| g.weight > 0) {
        let count = format!("≈{}", units(expected(goods, i, plan.focus, rolls)));
        let cell_w = 17.0 + d.text_width(&count);
        if gx > left && gx + cell_w > x + w {
            gx = left;
            y += 17.0;
        }
        let r = [gx, y, cell_w, 16.0];
        let focused = plan.focus == i as i32 + 1;
        let odds = format!("{} per roll, {} a roll{}", amount(g), percent(chance(goods, i, plan.focus)), if focused { ", in focus" } else { "" });
        if ui.hint(r, Some(good_icon(g)), format!("{} {count}", good_name(g)), odds) {
            ui.job = Some(j);
        }
        item(d, ui.host, good_icon(g), [gx, y], 16.0);
        d.text(&count, [gx + 17.0, y + 4.0], if focused { GOLD } else { DIM }, true);
        gx += cell_w + 7.0;
    }
    y += 18.0;
    d.fill([x, y, w, 1.0], LINE);
    y + 3.0 - y0
}

/// The card of a tab whose controls the installed datapack does not know.
fn draw_mismatch(d: &mut dyn DrawContext, what: &str, [x, y]: [f32; 2], w: f32) -> f32 {
    let line = format!("{what} need the Village Life datapack from the same release as this mod. Everything else still works.");
    let h = 28.0 + wrap(d, &line, w - 20.0).len() as f32 * 10.0;
    card(d, [x, y, w, h], false);
    d.text("The datapack does not match", [x + 10.0, y + 8.0], GOLD, true);
    paragraph(d, &line, [x + 10.0, y + 21.0], w - 20.0, DIM);
    h
}

fn draw_jobs(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, pick: Pick, x: f32, y0: f32, w: f32) -> f32 {
    if p.plans.is_none() {
        return draw_mismatch(d, "Job controls", [x, y0], w);
    }
    let mut y = y0;
    let spec = SPECIALTIES.get(p.spec).copied().unwrap_or("unknown");
    y += heading(d, &format!("Specialty: {spec}"), "", [x, y], w);
    let specs: Vec<(&str, Style, i32, &str)> = SPECIALTIES
        .iter()
        .enumerate()
        .map(|(i, name)| {
            let style = if i == p.spec { Style::Current } else { Style::Secondary };
            (*name, style, SPEC_BASE + i as i32, BENEFITS.get(i).copied().unwrap_or(""))
        })
        .collect();
    y += flow(d, ui, [x, y], w, &specs) + 4.0;
    y += paragraph(d, BENEFITS.get(p.spec).copied().unwrap_or(""), [x, y], w, FAINT) + 6.0;

    y += heading(d, "The block at your feet", "", [x, y], w);
    y += flow(d, ui, [x, y], w, &[
        ("Decorative", Style::Secondary, ACT_DECOR, "Marks the workstation you stand on as decoration, not a job."),
        ("Not decorative", Style::Secondary, ACT_UNMARK, "Lets villagers work at this block again."),
        ("Use as storage", Style::Secondary, ACT_STORAGE, "Collected goods may go into the container you stand on."),
        ("Not storage", Style::Secondary, ACT_EXCLUDE, "Collected goods stay out of the container you stand on."),
    ]) + 4.0;
    y += paragraph(
        d,
        "Stand on the block first. Limits also cap production. Reassignment can reset unused offers. Name or trade with a villager first to keep its job. Storage is separate.",
        [x, y], w, FAINT,
    ) + 6.0;

    y += heading(d, "Jobs", &format!("{} of {} at work", p.workers, p.villagers), [x, y], w);
    for j in 0..JOBS.len() {
        y += draw_job_row(d, ui, p, j, pick.job == Some(j), [x, y], w);
    }

    y += 6.0;
    let earned = |i: usize| i < 31 && p.built & (1 << i) != 0;
    let count = (0..BUILD_BONUSES.len()).filter(|&i| earned(i)).count();
    y += heading(d, "Building benefits", &format!("{count} of {} active", BUILD_BONUSES.len()), [x, y], w);
    for (i, text) in BUILD_BONUSES.iter().enumerate() {
        d.text(if earned(i) { "✔" } else { "·" }, [x + 2.0, y], if earned(i) { GREEN_TEXT } else { FAINT }, true);
        y += paragraph(d, text, [x + 14.0, y], w - 14.0, if earned(i) { TEXT } else { FAINT }) + 2.0;
    }
    y - y0
}

/// A job with its limit; its focus, goods and storage when it is open.
fn draw_job_row(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, j: usize, open: bool, [x, y0]: [f32; 2], w: f32) -> f32 {
    let job = &JOBS[j];
    let plan = p.plan(j);
    let count = p.counts[j];
    let r = [x, y0, w, 20.0];
    let (state, colour) = match plan.limit {
        None => (format!("{count} · no limit"), if count > 0 { TEXT } else { FAINT }),
        Some(0) => (format!("{count} · off"), if count > 0 { GOLD } else { FAINT }),
        Some(n) => (format!("{count} of {n}"), if count > n { GOLD } else { TEXT }),
    };
    let about = match plan.limit {
        Some(n) if count > n => "Over its limit. A villager who has traded keeps the job.".to_owned(),
        _ => format!("Click for its focus, goods and storage. This villager {}.", job.work),
    };
    let hover = ui.hint(r, Some(job.icon), format!("{}: {state}", job.label), about);
    if hover {
        ui.job = Some(j);
    }
    card(d, r, hover);
    if open {
        outline(d, r, 0x60F5C451);
    }
    ui.hit(r, Click::Job(j));
    item(d, ui.host, job.icon, [x + 3.0, y0 + 2.0], 16.0);
    d.text(job.label, [x + 23.0, y0 + 6.0], if open { GOLD } else { TEXT }, true);
    text_right(d, &state, [x + w - 42.0, y0 + 6.0], colour);
    let less = if plan.limit == Some(0) { Style::Disabled } else { Style::Secondary };
    button(d, ui, [x + w - 37.0, y0 + 3.0, 16.0, 14.0], "-", less, Click::Act(job_code(j, JOB_LESS)), None);
    button(d, ui, [x + w - 19.0, y0 + 3.0, 16.0, 14.0], "+", Style::Secondary, Click::Act(job_code(j, JOB_MORE)), None);
    if !open {
        return 22.0;
    }

    let (left, inner) = (x + 8.0, w - 8.0);
    let mut y = y0 + 24.0;
    let set = |on: bool| if on { Style::Current } else { Style::Secondary };
    let mut buttons = vec![
        ("No limit", set(plan.limit.is_none()), job_code(j, JOB_AUTO), "Any number of villagers may take this job."),
        ("Off", set(plan.limit == Some(0)), job_code(j, JOB_OFF), "No villager should have this job. One who has traded keeps it."),
        ("Next focus", Style::Secondary, job_code(j, JOB_FOCUS), "Favours the next item of the list. After the last one, no item."),
        ("Find sites", Style::Secondary, job_code(j, JOB_LOCATE), "Writes the claimed workstations to the chat and closes this panel."),
        ("Store here", Style::Secondary, job_code(j, JOB_ROUTE), "This job's goods go into the container you stand on, before the sack."),
    ];
    if plan.routed {
        buttons.push(("Usual storage", Style::Secondary, job_code(j, JOB_UNROUTE), "This job's goods go the usual way again."));
    }
    y += flow(d, ui, [left, y], inner, &buttons) + 4.0;
    let store = if plan.routed { "Goods go to the container you chose." } else { "Goods go the usual way." };
    y += paragraph(d, store, [left, y], inner, FAINT);

    let goods = goods_at(p.level, j);
    let focus = goods.get((plan.focus - 1).max(0) as usize).filter(|_| plan.focus > 0);
    let line = match focus {
        Some(g) => {
            let i = plan.focus as usize - 1;
            format!("Focus: {}, {} instead of {} a roll.", good_name(g), percent(chance(goods, i, plan.focus)), percent(chance(goods, i, 0)))
        }
        None => "No focus. A focus doubles one item's weight.".to_owned(),
    };
    y += paragraph(d, &line, [left, y], inner, if focus.is_some() { GOLD_SOFT } else { FAINT }) + 4.0;
    y += draw_odds(d, ui, p, j, [left, y], inner) + 4.0;
    d.fill([x + 2.0, y0 + 22.0, 1.0, y - y0 - 24.0], 0x60F5C451);
    y + 2.0 - y0
}

/// Every item of a job: units per roll and chance now, and at the next level.
fn draw_odds(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, j: usize, [x, y0]: [f32; 2], w: f32) -> f32 {
    let focus = p.plan(j).focus;
    let now = goods_at(p.level, j);
    let next = p.next_level().map(|l| (l, goods_at(p.level + 1, j)));
    let title = "Per roll";
    let fact = next.map_or("highest level".to_owned(), |(l, _)| format!("now → {}", l.label));
    let mut y = y0 + heading(d, title, &fact, [x, y0], w);
    let cols = if w > 360.0 { 2 } else { 1 };
    let cw = (w / cols as f32).floor();
    for (i, g) in now.iter().enumerate() {
        let (cx, cy) = (x + (i % cols) as f32 * cw, y + (i / cols) as f32 * 21.0);
        let after = next.and_then(|(l, goods)| goods.get(i).map(|n| (l, n, chance(goods, i, focus))));
        let odds = if g.weight > 0 {
            let mut amounts = amount(g);
            let mut odds = percent(chance(now, i, focus));
            if let Some((_, n, c)) = after {
                if amount(n) != amounts {
                    amounts += &format!(" → {}", amount(n));
                }
                if percent(c) != odds {
                    odds += &format!(" → {}", percent(c));
                }
            }
            format!("{amounts} units · {odds}")
        } else {
            let first = (p.level + 1..=LEVELS.len() as i32).find(|&l| goods_at(l, j).get(i).is_some_and(|g| g.weight > 0));
            match first {
                Some(l) => format!("from level {l}: {} · {}", amount(&goods_at(l, j)[i]), percent(chance(goods_at(l, j), i, focus))),
                None => "not at any level".to_owned(),
            }
        };
        let name = good_name(g);
        ui.hint([cx, cy, cw, 20.0], Some(good_icon(g)), name.clone(), odds.clone());
        item(d, ui.host, good_icon(g), [cx, cy + 1.0], 16.0);
        let colour = if focus == i as i32 + 1 { GOLD } else if g.weight > 0 { TEXT } else { FAINT };
        d.text(&fit(d, &name, cw - 24.0), [cx + 20.0, cy + 1.0], colour, true);
        d.text(&fit(d, &odds, cw - 24.0), [cx + 20.0, cy + 11.0], if g.weight > 0 { DIM } else { FAINT }, true);
    }
    y += now.len().div_ceil(cols) as f32 * 21.0;
    y - y0
}

fn draw_trades(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, pick: Pick, x: f32, y0: f32, w: f32) -> f32 {
    if p.stock.is_none() {
        let h = draw_mismatch(d, "The trades on this tab", [x, y0], w);
        let old = [("Open the Trade Board", Style::Secondary, ACT_TRADES, "Opens the datapack's own trade menu.")];
        return h + 6.0 + flow(d, ui, [x, y0 + h + 6.0], w, &old);
    }
    let mut y = y0;
    let change = if p.refresh > 0 { format!("new offers in {}", plural(p.refresh, "day", "days")) } else { "new offers are due".to_owned() };
    y += heading(d, "On offer", &change, [x, y], w);
    let offers = p.offers();
    let picked = pick.trade.or(offers.first().map(|o| o.0));
    if offers.is_empty() {
        y += paragraph(d, "Nothing on offer now.", [x, y], w, FAINT) + 4.0;
    }
    for &(i, have) in &offers {
        y += draw_offered(d, ui, i, have, picked == Some(i), [x, y], w);
    }
    y += paragraph(d, "You pay from your sack and your inventory.", [x, y + 2.0], w, FAINT) + 8.0;

    let rest: Vec<usize> = (0..TRADES.len()).filter(|i| offers.iter().all(|o| o.0 != *i)).collect();
    if !rest.is_empty() {
        y += heading(d, "Not on offer", "", [x, y], w);
    }
    for i in rest {
        let t = &TRADES[i];
        let why = if t.level > p.level { format!("from level {}", t.level) } else { "another time".to_owned() };
        let (h, _) = trade_line(d, ui, t, (&why, FAINT), false, [x, y], w);
        y += h;
    }
    y - y0
}

/// A trade as one row: its price, its goods and a note. Narrow windows put the note below.
fn trade_line(d: &mut dyn DrawContext, ui: &mut Ui, t: &Trade, (note, note_colour): (&str, u32), live: bool, [x, y]: [f32; 2], w: f32) -> (f32, [f32; 4]) {
    let narrow = w < 380.0;
    let r = [x, y, w, if narrow { 31.0 } else { 20.0 }];
    let hover = ui.hint(r, Some(t.get), deal(t, 1), note.to_owned());
    card(d, r, hover && live);
    let half = if narrow { ((w - 6.0) / 2.0).floor() } else { ((w - 126.0) / 2.0).floor() };
    let colour = if live { TEXT } else { FAINT };
    for (k, (count, id)) in [(t.cost, t.give), (t.amount, t.get)].into_iter().enumerate() {
        let cx = x + 3.0 + k as f32 * half;
        item(d, ui.host, id, [cx, y + 2.0], 16.0);
        d.text(&fit(d, &format!("{count}× {}", words(id)), half - 32.0), [cx + 19.0, y + 6.0], colour, true);
    }
    d.text("→", [x + half - 8.0, y + 6.0], FAINT, true);
    if narrow {
        d.text(&fit(d, note, w - 30.0), [x + 22.0, y + 20.0], note_colour, true);
    } else {
        text_right(d, note, [x + w - 6.0, y + 6.0], note_colour);
    }
    (r[3] + 2.0, r)
}

/// A trade on offer; the amounts to trade when it is picked.
fn draw_offered(d: &mut dyn DrawContext, ui: &mut Ui, i: usize, have: i32, open: bool, [x, y0]: [f32; 2], w: f32) -> f32 {
    let t = &TRADES[i];
    let most = affordable(t, have);
    let (note, colour) = if most > 0 { (format!("you have {have}"), GREEN_TEXT) } else { (format!("have {have}, missing {}", t.cost - have), RED_TEXT) };
    let (h, r) = trade_line(d, ui, t, (&note, colour), true, [x, y0], w);
    ui.hit(r, Click::Trade(i));
    if !open {
        return h;
    }
    outline(d, r, 0x60F5C451);
    let mut y = y0 + h + 2.0;
    let left = x + 8.0;
    let bw = 62.0;
    let tx = left + bw + 8.0;
    let tw = x + w - tx;
    let max_label = format!("Max {most}×");
    let rows = [
        ("Trade 1×", 1, TRADE_BASE + i as i32, Style::Primary),
        ("Trade 5×", BULK_TIMES, BULK_BASE + i as i32, Style::Secondary),
        (max_label.as_str(), most, BULK_BASE + BULK_MAX + i as i32, Style::Secondary),
    ];
    for (label, times, code, style) in rows {
        let can = times > 0 && times <= most;
        let line = if can {
            deal(t, times)
        } else if times > 0 {
            format!("{}, missing {}", deal(t, times), t.cost * times - have)
        } else {
            "You cannot pay for one yet.".to_owned()
        };
        let lines = wrap(d, &line, tw).len() as f32;
        let hint = format!("Costs and brings: {line}");
        button(d, ui, [left, y, bw, FLOW_H], label, if can { style } else { Style::Disabled }, Click::Act(code), Some(&hint));
        paragraph(d, &line, [tx, y + if lines > 1.0 { 0.0 } else { 4.0 }], tw, if can { TEXT } else { FAINT });
        y += (lines * 10.0).max(FLOW_H) + 3.0;
    }
    let stays = if t.permanent { "Always on offer." } else { "On offer until the next change." };
    y += paragraph(d, stays, [left, y], x + w - left, FAINT) + 4.0;
    d.fill([x + 2.0, y0 + h, 1.0, y - y0 - h - 4.0], 0x60F5C451);
    y - y0
}

fn draw_request(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, x: f32, y0: f32, w: f32) -> f32 {
    let Some(r) = p.request() else {
        let c = [x, y0, w, 56.0];
        card(d, c, false);
        item(d, ui.host, "emerald", [x + 10.0, y0 + 10.0], 16.0);
        d.text("No request right now", [x + 34.0, y0 + 10.0], TEXT, true);
        let gap = plural(REQUEST_GAP_DAYS, "day", "days");
        paragraph(d, &format!("The village asks for help now and then: a new request comes {gap} after the last delivery. Ring the bell again then."), [x + 34.0, y0 + 22.0], w - 44.0, DIM);
        return 56.0 + draw_request_footer(d, p, x, y0 + 64.0, w);
    };
    let c = [x, y0, w, 92.0];
    card(d, c, false);
    let slot = [x + 10.0, y0 + 10.0, 40.0, 40.0];
    rounded(d, slot, 0x40000000);
    outline(d, slot, LINE);
    item(d, ui.host, r.icon, [slot[0] + 4.0, slot[1] + 4.0], 32.0);
    let tx = x + 60.0;
    d.text("The village asks for", [tx, y0 + 11.0], FAINT, true);
    d.text(r.label, [tx, y0 + 22.0], GOLD, true);
    d.text(&fit(d, r.why, w - 70.0 - 110.0), [tx, y0 + 33.0], DIM, true);
    // The reward, at the right.
    let rx = x + w - 104.0;
    let reward = [rx, y0 + 10.0, 94.0, 32.0];
    rounded(d, reward, 0x2832C26A);
    item(d, ui.host, "emerald", [rx + 4.0, y0 + 18.0], 16.0);
    d.text(&format!("{} emeralds", r.emeralds), [rx + 24.0, y0 + 14.0], GREEN_TEXT, true);
    d.text(&format!("+{} XP", r.emeralds * 5), [rx + 24.0, y0 + 26.0], DIM, true);
    ui.hint(reward, Some("emerald"), "Reward", "Emeralds and experience. A delivered request also counts toward the next level.");
    let have = p.have.min(r.count);
    let source = "Sack + inventory";
    d.text(source, [x + 10.0, y0 + 56.0], FAINT, true);
    let carried = format!("{} / {}", p.have, r.count);
    text_right(d, &carried, [x + w - 10.0, y0 + 56.0], if p.have >= r.count { GREEN_TEXT } else { TEXT });
    let bx = x + 18.0 + d.text_width(source);
    let bw = x + w - 18.0 - d.text_width(&carried) - bx;
    bar(d, [bx, y0 + 59.0, bw, 4.0], have, r.count, if p.have >= r.count { GREEN_TEXT } else { GOLD });
    let (label, style) = if p.have >= r.count {
        (format!("Deliver {}", r.label), Style::Primary)
    } else {
        (format!("Bring {} more", r.count - p.have), Style::Disabled)
    };
    button(d, ui, [x + 8.0, y0 + 68.0, w - 16.0, 18.0], &label, style, Click::Act(ACT_DELIVER), Some("Uses your sack first, then your inventory."));
    92.0 + draw_request_footer(d, p, x, y0 + 100.0, w)
}

fn draw_request_footer(d: &mut dyn DrawContext, p: &Panel, x: f32, y: f32, w: f32) -> f32 {
    let line = match p.next_level() {
        Some(next) => format!("Delivered so far: {}. {} needs {}, and requests are optional.", p.done, next.label, plural(next.requests, "request", "requests")),
        None => format!("Delivered so far: {}. Requests are optional.", p.done),
    };
    8.0 + paragraph(d, &line, [x, y], w, FAINT)
}

fn draw_levels(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, x: f32, y0: f32, w: f32) -> f32 {
    let row_h = LEVEL_ROW_H;
    for (k, lvl) in LEVELS.iter().enumerate() {
        let n = k as i32 + 1;
        let y = y0 + k as f32 * row_h;
        let current = n == p.level;
        let reached = n <= p.level;
        let r = [x, y, w, row_h - 4.0];
        let about = std::iter::once(lvl.unlock).chain(lvl.perks.iter().map(|(_, text)| *text)).collect::<Vec<_>>().join(" ");
        let hover = ui.hint(r, None, format!("Level {n}: {}", lvl.label), about);
        if current {
            rounded(d, r, 0x26F5C451);
            outline(d, r, 0x60F5C451);
        } else {
            card(d, r, hover);
        }
        // The line that joins the badges.
        if k + 1 < LEVELS.len() {
            d.fill([x + 15.0, y + 23.0, 2.0, row_h - 16.0], if n < p.level { GREEN } else { TRACK });
        }
        let badge = [x + 6.0, y + 5.0, 20.0, 20.0];
        rounded(d, badge, if current { GOLD } else if reached { GREEN } else { 0x30FFFFFF });
        let mark = if reached && !current { "✔".to_owned() } else { n.to_string() };
        text_centre(d, &mark, badge, 6.0, if current { 0xFF2A2110 } else { TEXT });
        let tx = x + 34.0;
        d.text(lvl.label, [tx, y + 5.0], if current { GOLD } else if reached { TEXT } else { DIM }, true);
        let needs = if lvl.requests > 0 {
            format!("{} villagers · {}", lvl.villagers, plural(lvl.requests, "request", "requests"))
        } else {
            format!("{} villagers", lvl.villagers)
        };
        text_right(d, &needs, [x + w - 8.0, y + 5.0], if reached { GREEN_TEXT } else { FAINT });
        let mut perks = format!("{} a day · up to {} days", plural(lvl.per_day, "roll", "rolls"), lvl.max_days);
        for (short, _) in lvl.perks {
            perks += &format!(" · {short}");
        }
        let mut room = w - 44.0;
        if current && TRADER_LEVEL > 0 && n >= TRADER_LEVEL {
            let wait = (TRADER_GAP_DAYS - p.trader_days).max(0);
            let t = if wait == 0 { "trader due".to_owned() } else { format!("trader in {}", plural(wait, "day", "days")) };
            text_right(d, &t, [x + w - 8.0, y + 17.0], GOLD_SOFT);
            room -= d.text_width(&t) + 8.0;
        }
        d.text(&fit(d, &perks, room), [tx, y + 17.0], if reached { DIM } else { FAINT }, true);
    }
    LEVELS.len() as f32 * row_h
}

/// The panel's buttons beside the tabs: label, short label, code, what it does.
const PILLS: [(&str, &str, i32, &str); 2] = [
    ("Buildings", "Build", ACT_BUILDINGS, "Self-building village structures (preview + confirm)."),
    ("Border", "Border", ACT_BORDER, "Marks the village's edge in the world for a while."),
];

/// The tab bar in `[x, y, w]`: the tabs, then the pills, tighter as the room shrinks. Returns
/// where the free room starts, and whether the pills found a place.
fn draw_tab_bar(d: &mut dyn DrawContext, ui: &mut Ui, p: &Panel, open: Tab, [x, ty, w]: [f32; 3]) -> (f32, bool) {
    let tab_text: f32 = TABS.iter().map(|(_, l)| d.text_width(l)).sum();
    let tabs_w = |pad: f32| tab_text + TABS.len() as f32 * (2.0 * pad + 2.0);
    let pills_w = |short: bool| 8.0 + PILLS.iter().map(|p| d.text_width(if short { p.1 } else { p.0 }) + 16.0).sum::<f32>();
    let fitting = [(7.0, false), (5.0, false), (4.0, false), (4.0, true)].into_iter().find(|&(pad, short)| tabs_w(pad) + pills_w(short) <= w);
    // Without the pills, the tabs shrink until they fit.
    let pad = fitting.map_or_else(|| ((w - tab_text) / (2.0 * TABS.len() as f32) - 1.0).floor().clamp(1.0, 7.0), |f| f.0);
    let mut tx = x;
    for (tab, label) in TABS {
        let badge = match tab {
            Tab::Work if p.can_collect() => Some(GREEN_TEXT),
            Tab::Request => p.request().map(|r| if p.have >= r.count { GREEN_TEXT } else { GOLD }),
            _ => None,
        };
        let lw = d.text_width(label);
        let r = [tx, ty, lw + 2.0 * pad, TABS_H];
        let active = open == tab;
        let hover = ui.hover(r);
        if hover && !active {
            rounded(d, [r[0], r[1] + 1.0, r[2], r[3] - 2.0], 0x18FFFFFF);
        }
        d.text(label, [tx + pad, ty + 5.0], if active { TEXT } else if hover { DIM } else { FAINT }, true);
        if let Some(c) = badge {
            d.fill([tx + pad + lw + 1.0, ty + 4.0, 3.0, 3.0], c);
        }
        if active {
            d.fill([tx + 2.0, ty + TABS_H - 2.0, r[2] - 4.0, 2.0], GOLD);
        }
        ui.hit(r, Click::Tab(tab));
        tx += r[2] + 2.0;
    }
    let Some((_, short)) = fitting else { return (tx, false) };
    d.fill([tx + 3.0, ty + 4.0, 1.0, TABS_H - 8.0], LINE);
    tx += 8.0;
    for (long, brief, code, tip) in PILLS {
        let label = if short { brief } else { long };
        let r = [tx, ty + 2.0, d.text_width(label) + 12.0, TABS_H - 4.0];
        let hover = ui.hint(r, None, label, tip);
        rounded(d, r, if hover { CARD_HOVER } else { CARD });
        outline(d, r, if hover { GOLD } else { LINE });
        d.text(label, [tx + 6.0, ty + 5.0], if hover { GOLD_SOFT } else { DIM }, true);
        ui.hit(r, Click::Act(code));
        tx += r[2] + 4.0;
    }
    (tx, true)
}

fn draw_panel(d: &mut dyn DrawContext, ui: &mut Ui, view: &mut View, win: [f32; 4]) {
    let [x, y, w, h] = win;
    let Some(p) = view.panel.clone() else {
        text_centre(d, "This village's data is not readable.", win, h / 2.0 - 10.0, DIM);
        text_centre(d, "Install the pack and the mod of one release.", win, h / 2.0 + 2.0, FAINT);
        return;
    };
    let ty = y + HEADER_H + 2.0;
    d.fill([x + 1.0, ty + TABS_H, w - 2.0, 1.0], LINE);
    let (free, pills) = draw_tab_bar(d, ui, &p, view.tab, [x + PAD, ty, w - 2.0 * PAD]);
    ui.foot_pills = !pills;
    let room = x + w - PAD - free - 8.0;
    if let Some((text, colour, _)) = &view.notice {
        if d.text_width(text) <= room {
            text_right(d, text, [x + w - PAD, ty + 5.0], *colour);
        } else {
            ui.foot_notice = Some((text.clone(), *colour));
        }
    } else if view.pending.is_some() && d.text_width("Working…") <= room {
        text_right(d, "Working…", [x + w - PAD, ty + 5.0], FAINT);
    }

    // The tab's content, scrolled.
    let area = [x + PAD, ty + TABS_H + 6.0, w - 2.0 * PAD, (y + h - FOOTER_H - 4.0) - (ty + TABS_H + 6.0)];
    view.area = area;
    let _ = d.push_clip(area);
    ui.clip = Some(area);
    let content = draw_tab(d, ui, &p, view.tab, view.pick, [area[0], area[1] - view.scroll, area[2], area[3]]);
    ui.clip = None;
    let _ = d.pop_clip();
    view.content_h = content;
    // Content that shrank (a closed row, a new view) must not leave the tab scrolled past its end.
    view.scroll = view.scroll.min((content - area[3]).max(0.0));
    if content > area[3] {
        let bar_h = (area[3] * area[3] / content).max(12.0);
        let bar_y = area[1] + (area[3] - bar_h) * (view.scroll / (content - area[3])).clamp(0.0, 1.0);
        d.fill([area[0] + area[2] + 3.0, area[1], 2.0, area[3]], 0x20FFFFFF);
        d.fill([area[0] + area[2] + 3.0, bar_y, 2.0, bar_h], 0x80FFFFFF);
    }
    // Draw the header last, so a hovered job is known to its villager.
    draw_header(d, ui, &p, win);
}

// ----------------------------------------------------------- offer draw --

fn draw_offer(d: &mut dyn DrawContext, ui: &mut Ui, view: &View, win: [f32; 4]) {
    let Some(o) = view.offer.clone() else { return };
    let [x, y, w, h] = win;
    // Header: the bell, the title, and three of the villagers.
    let face = [x + PAD, y + PAD - 2.0, 32.0, 32.0];
    rounded(d, face, 0x30000000);
    outline(d, face, LINE);
    item(d, ui.host, "bell", [face[0] + 4.0, face[1] + 4.0], 24.0);
    d.text("A village is forming", [face[0] + 42.0, y + 9.0], GOLD, true);
    let sub = format!("{} have made their homes here.", plural(o.villagers, "villager", "villagers"));
    d.text(&fit(d, &sub, w - 150.0), [face[0] + 42.0, y + 21.0], DIM, true);
    for (k, job) in ["farmer", "none", "librarian"].into_iter().enumerate() {
        let r = [x + w - PAD - 96.0 + k as f32 * 30.0, y + 2.0, 32.0, HEADER_H - 4.0];
        villager(d, ui, r, Some(job));
    }
    if let Some((text, colour, _)) = &view.notice {
        let shown = fit(d, text, w - 2.0 * PAD);
        text_right(d, &shown, [x + w - PAD, y + HEADER_H - 2.0], *colour);
    }
    d.fill([x + 1.0, y + HEADER_H + 8.0, w - 2.0, 1.0], LINE);

    // Body: the compass to the spot, and what the villagers ask.
    let by = y + HEADER_H + 16.0;
    let buttons_y = y + h - FOOTER_H - 28.0;
    let cs = (buttons_y - by - 8.0).min(110.0).max(60.0);
    let comp = [x + PAD, by, cs, cs];
    card(d, comp, false);
    if o.kind == 3 {
        text_centre(d, "No spot", comp, cs / 2.0 - 8.0, FAINT);
        text_centre(d, "found", comp, cs / 2.0 + 2.0, FAINT);
    } else {
        compass(d, ui.host, comp, o.spot);
        ui.hint(comp, Some("compass"), format!("{} at {} {} {}", if o.kind == 2 { "The bell" } else { "The spot" }, o.spot[0], o.spot[1], o.spot[2]), "The arrow turns with you: walk the way it points.");
    }
    let tx = comp[0] + cs + 12.0;
    let tw = x + w - PAD - tx;
    let mut ty = by;
    let (head, body) = match o.kind {
        1 => (
            "The glowing bell post marks the best spot",
            format!("Flat, open, beside a path and near the middle of the homes: {}, matched to the houses around it. Its barrel is the village storehouse.", o.style_label()),
        ),
        2 => ("They already gather at the glowing bell", "Make it the village bell, and the village forms around it.".to_owned()),
        _ => ("No flat, open spot near the middle of the homes", "Stand where the bell post should go and choose Build here.".to_owned()),
    };
    d.text(&fit(d, head, tw), [tx, ty], TEXT, true);
    ty += 12.0;
    ty += paragraph(d, &body, [tx, ty], tw, DIM) + 6.0;
    let facts: Vec<(&'static str, String)> = [
        (o.kind != 3).then(|| {
            // The live distance, as the panel's header gives it; the view's is from when it was made.
            let dist = bearing(ui.host, o.spot).1.map_or(o.dist, |d| d.round() as i32);
            let dir = if o.dir.is_empty() { "away".to_owned() } else { format!("{} of you", o.dir) };
            ("map", format!("{dist} m {dir}, at {} {} {}", o.spot[0], o.spot[1], o.spot[2]))
        }),
        Some(("compass", format!("The village reaches {} blocks around the bell", o.radius))),
        Some(("bell", "Ring the bell to collect what they make".to_owned())),
    ]
    .into_iter()
    .flatten()
    .collect();
    for (icon, text) in facts {
        if ty + 16.0 > buttons_y - 4.0 {
            break;
        }
        item(d, ui.host, icon, [tx, ty], 16.0);
        d.text(&fit(d, &text, tw - 22.0), [tx + 22.0, ty + 4.0], DIM, true);
        ty += 19.0;
    }

    // Buttons, as the dialog offers them.
    let build_hint = format!("Builds {} at the glowing spot.", o.style_label());
    let mut row: Vec<(&str, Style, i32, &str)> = Vec::new();
    match o.kind {
        1 => {
            row.push(("Build the post", Style::Primary, ACT_BUILD, &build_hint));
            row.push(("Another spot", Style::Secondary, ACT_ANOTHER, "Rules out this spot and shows the next best one."));
            row.push(("Build here", Style::Secondary, ACT_STAND, "Builds it where you stand. Needs 3×3 flat ground and 5 blocks of air where you stand."));
        }
        2 => row.push(("Make it the village bell", Style::Primary, ACT_ADOPT, "The village forms around this bell.")),
        _ => row.push(("Build here", Style::Primary, ACT_STAND, "Builds it where you stand. Needs 3×3 flat ground and 5 blocks of air where you stand.")),
    }
    let later = format!("Asks again in {}.", plural(SNOOZE_DAYS, "day", "days"));
    row.push(("Not now", Style::Quiet, ACT_LATER, &later));
    let gap = 5.0;
    let bw = ((w - 2.0 * PAD - gap * (row.len() - 1) as f32) / row.len() as f32).floor();
    for (k, (label, style, code, hint)) in row.into_iter().enumerate() {
        let r = [x + PAD + k as f32 * (bw + gap), buttons_y, bw, 20.0];
        button(d, ui, r, label, style, Click::Act(code), Some(hint));
    }
}

/// Protected workers count toward a cap. Only the server knows which claims it can release.
fn job_warning(p: &Panel, code: i32) -> Option<String> {
    if code == ACT_DECOR {
        return Some("Mark this workstation as decorative? Its current worker may lose the job.".to_owned());
    }
    let (j, op) = job_of(code)?;
    let count = p.counts[j];
    let limit = match op {
        JOB_OFF => 0,
        JOB_LESS => (p.plan(j).limit.unwrap_or(count) - 1).max(0),
        _ => return None,
    };
    (count > limit).then(|| format!(
        "{}: set the limit to {limit}? Up to {} of {count} workers could lose this job.",
        JOBS[j].label, count - limit
    ))
}

// ---------------------------------------------------------------- frame --

fn draw(d: &mut dyn DrawContext, host: &dyn ClientHost, mouse: [f32; 2], view: &mut View) {
    let size = d.size();
    host.apply_screen_blur();
    view.frames = view.frames.saturating_add(1);
    let fade = (view.frames as f32 / 6.0).min(1.0);
    d.fill([0.0, 0.0, size[0], size[1]], (((0x70 as f32) * fade) as u32) << 24);
    let win = window(size);
    // A short slide up as the screen opens.
    let lift = ((1.0 - fade) * 8.0).round();
    let win = [win[0], win[1] + lift, win[2], win[3]];
    let [x, y, w, h] = win;
    rounded(d, [x - 1.0, y + 2.0, w + 2.0, h], 0x50000000);
    d.fill_gradient([x + 1.0, y, w - 2.0, h], WINDOW_TOP, WINDOW_BOTTOM);
    d.fill_gradient([x, y + 1.0, 1.0, h - 2.0], WINDOW_TOP, WINDOW_BOTTOM);
    d.fill_gradient([x + w - 1.0, y + 1.0, 1.0, h - 2.0], WINDOW_TOP, WINDOW_BOTTOM);
    outline(d, win, EDGE);
    // A gold rule along the top edge.
    d.fill([x + 1.0, y, w - 2.0, 1.0], 0x90F5C451);

    let mut ui = Ui { host, mouse, clip: None, hits: Vec::new(), strip: None, job: None, busy: view.pending.is_some(), foot_notice: None, foot_pills: false };
    if let Some(question) = view.confirm.and_then(|code| job_warning(view.panel.as_ref()?, code)) {
        let left = x + PAD;
        d.text("Confirm job change", [left, y + 12.0], GOLD, true);
        let used = paragraph(d, &question, [left, y + 32.0], w - 2.0 * PAD, TEXT);
        paragraph(d, "Unused offers can disappear. Cancel and name or trade with villagers first to protect them.", [left, y + 40.0 + used], w - 2.0 * PAD, RED_TEXT);
        let by = y + h - 30.0;
        button(d, &mut ui, [left, by, 68.0, 18.0], "Cancel", Style::Primary, Click::Cancel, None);
        button(d, &mut ui, [x + w - PAD - 86.0, by, 86.0, 18.0], "Apply change", Style::Secondary, Click::Confirm, None);
        view.hits = ui.hits;
        return;
    }
    match view.screen {
        Screen::Panel => draw_panel(d, &mut ui, view, win),
        Screen::Offer => draw_offer(d, &mut ui, view, win),
    }

    // Footer: what the thing under the mouse is or does, and Close.
    let fy = y + h - FOOTER_H;
    d.fill([x + 1.0, fy, w - 2.0, 1.0], LINE);
    let close = [x + w - PAD - 56.0, fy + 4.0, 56.0, FOOTER_H - 8.0];
    button(d, &mut ui, close, "Close", Style::Secondary, Click::Close, None);
    let mut strip_end = close[0];
    if ui.foot_pills {
        for (_, label, code, tip) in PILLS.into_iter().rev() {
            let pw = d.text_width(label) + 10.0;
            strip_end -= pw + 4.0;
            button(d, &mut ui, [strip_end, close[1], pw, close[3]], label, Style::Secondary, Click::Act(code), Some(tip));
        }
    }
    let strip_w = strip_end - x - PAD - 8.0;
    if let Some((text, colour)) = ui.foot_notice.take() {
        for (k, line) in wrap(d, &text, strip_w).iter().take(2).enumerate() {
            d.text(&fit(d, line, strip_w), [x + PAD, fy + 3.0 + k as f32 * 10.0], colour, true);
        }
    } else {
        draw_strip(d, &mut ui, view.screen, [x + PAD, fy], strip_w);
    }

    view.hits = ui.hits;
    if let Some((_, _, frames)) = view.notice.as_mut() {
        *frames = frames.saturating_sub(1);
        if *frames == 0 {
            view.notice = None;
        }
    }
}

/// What the thing under the mouse is or does.
fn draw_strip(d: &mut dyn DrawContext, ui: &mut Ui, screen: Screen, [x, fy]: [f32; 2], strip_w: f32) {
    let (icon, head, line) = ui.strip.take().unwrap_or_else(|| match screen {
        Screen::Panel => (Some("bell"), "Village panel".to_owned(), "Ring the bell or press the Open village key to come back.".to_owned()),
        Screen::Offer => (Some("bell"), "Village offer".to_owned(), "Answer here, or walk away: the offer waits a while.".to_owned()),
    });
    let mut tx = x;
    if let Some(icon) = icon {
        item(d, ui.host, icon, [tx, fy + 4.0], 16.0);
        tx += 20.0;
    }
    let room = strip_w - (tx - x);
    let head_shown = fit(d, &head, room);
    d.text(&head_shown, [tx, fy + 3.0], TEXT, true);
    d.text(&fit(d, &line, room), [tx, fy + 13.0], FAINT, true);
}

/// What a click does at once, and what it leaves for the next client tick.
fn apply_click(v: &mut View, click: Click) {
    if let Some(code) = v.confirm {
        match click {
            Click::Confirm => v.outbox.push(Click::Act(code)),
            Click::Cancel | Click::Close => {}
            _ => return,
        }
        v.confirm = None;
        v.hits.clear();
        return;
    }
    match click {
        Click::Confirm | Click::Cancel => {}
        Click::Tab(t) => {
            v.tab = t;
            v.scroll = 0.0;
        }
        Click::Job(j) => v.pick.job = (v.pick.job != Some(j)).then_some(j),
        Click::Trade(i) => v.pick.trade = Some(i),
        // One act at a time: a second click before the answer must not pay twice.
        Click::Act(_) if v.pending.is_some() || v.outbox.iter().any(|c| matches!(c, Click::Act(_))) => {}
        Click::Act(code) => {
            if v.panel.as_ref().and_then(|p| job_warning(p, code)).is_some() {
                v.confirm = Some(code);
                v.hits.clear();
                return;
            }
            if let Some((i, _)) = trade_of(code) {
                v.pick.trade = Some(i);
            }
            v.outbox.push(click);
        }
        Click::Close => v.outbox.push(click),
    }
}

/// Counts a client tick without an answer. A server without this code never answers it.
fn wait_for_answer(v: &mut View, open: bool) {
    if v.pending.is_none() {
        return;
    }
    v.waited += 1;
    if v.waited > ANSWER_TICKS {
        v.pending = None;
        if open {
            v.notice = Some(("No answer. Reopen the panel before you try again.".to_owned(), RED_TEXT, NOTICE_FRAMES));
        }
    }
}

// ----------------------------------------------------------------- hooks --

#[derive(Default)]
struct Mod;

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
        r.register_key_mapping(
            KeyRegistration::new(OPEN_MAPPING, "key.keyboard.j")
                .label("Open village")
                .modifiers(ClientModifiers::new(0))
                .context(KeyConflictContext::InGame),
        );
        let mut payloads = r.payload_handlers();
        // Optional: a client without the mod still joins, and gets the datapack's dialogs.
        let mut v = payloads.registrar("1").optional();
        let act_token = v.play_to_server_typed::<Act>(PayloadId("village_ui:act".into()), |a, cx| {
            let player = cx.player().map_err(|e| format!("{e:?}"))?;
            QUEUE.lock().unwrap().push((player.uuid(), a));
            Ok(())
        });
        let state_token = v.play_to_client_typed::<State>(PayloadId("village_ui:state".into()), |s, cx| {
            let open = with_view(|view| apply_state(view, s.code.0, &s.view));
            if let Ok(host) = cx.client_host() {
                match open {
                    Some(true) if host.mod_screen() != Some(ID) => {
                        with_view(|v| v.frames = 0);
                        host.mod_screen_open(ID);
                    }
                    Some(false) => host.mod_screen_close(ID),
                    _ => {}
                }
            }
            Ok(())
        });
        let _ = ACT.set(act_token);
        let _ = STATE.set(state_token);
    }

    /// The tag is re-added by the client's hello, so a player who drops the mod gets dialogs again.
    fn player_logged_in(&self, host: &mut dyn ServerHost, event: &mut PlayerLoggedInEvent<'_>) {
        let who = uuid_text(event.player);
        MODUI.lock().unwrap().retain(|u| *u != event.player);
        run(host, &format!("tag {who} remove vl.modui"));
        run(host, &format!("scoreboard players set {who} vl.uiopen 0"));
    }

    /// Runs the queued acts, then sends the views the datapack left last tick (`vl.uiopen`).
    fn server_tick(&self, host: &mut dyn ServerHost, event: &mut ServerTickEvent<'_>) {
        if !matches!(event.phase, ServerTickPhase::ServerTickStart { .. }) {
            return;
        }
        let acts = std::mem::take(&mut *QUEUE.lock().unwrap());
        for (uuid, a) in acts {
            if a.kind.0 == ACT_HELLO {
                let mut modui = MODUI.lock().unwrap();
                if !modui.contains(&uuid) {
                    modui.push(uuid);
                }
            }
            act(host, &uuid_text(uuid), a);
        }
        // One check per player with the mod, without feedback; the reads follow only when due.
        let modui = MODUI.lock().unwrap().clone();
        let due: Vec<u128> = modui
            .into_iter()
            .filter(|&u| run(host, &format!("execute if score {} vl.uiopen matches 1..", uuid_text(u))))
            .collect();
        if due.is_empty() {
            return;
        }
        for (uuid, state) in read_views(host, &due) {
            if let (Some(token), Some(player)) = (STATE.get(), host.player(uuid)) {
                let _ = token.send(host, player, &state);
            }
        }
    }

    fn client_tick_pre(&self, host: &mut dyn ClientHost, _: &mut ClientTickPreEvent) {
        if host.local_player().is_none() {
            with_view(|v| v.greeted = false);
            return;
        }
        let Some(token) = ACT.get() else { return };
        if !with_view(|v| std::mem::replace(&mut v.greeted, true)) {
            let _ = token.send(host, &Act { kind: VarInt(ACT_HELLO), arg: VarInt(0) });
        }
        if host.consume_click(ID, OPEN_MAPPING) {
            with_view(|v| v.outbox.push(Click::Act(ACT_PANEL)));
        }
        let open = host.mod_screen() == Some(ID);
        with_view(|v| wait_for_answer(v, open));
        let outbox = with_view(|v| std::mem::take(&mut v.outbox));
        for click in outbox {
            match click {
                Click::Close => host.mod_screen_close(ID),
                Click::Act(code) => {
                    with_view(|v| {
                        v.pending = Some(code);
                        v.waited = 0;
                        v.notice = None;
                    });
                    let _ = token.send(host, &Act { kind: VarInt(ACT_TRIGGER), arg: VarInt(code) });
                }
                Click::Tab(_) | Click::Job(_) | Click::Trade(_) | Click::Confirm | Click::Cancel => {}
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

    fn screen_mouse_button_pressed_pre(&self, host: &dyn ClientHost, event: &mut ScreenMouseButtonPressedPreEvent<'_>) -> Flow {
        if host.mod_screen() != Some(ID) {
            return Flow::Continue;
        }
        let (at, button) = (event.screen.mouse, event.button);
        if button != 0 {
            return Flow::Cancel;
        }
        with_view(|v| {
            let Some(click) = v.hits.iter().rev().find(|(r, _)| inside(at, *r)).map(|(_, c)| *c) else { return };
            apply_click(v, click);
        });
        Flow::Cancel
    }

    fn screen_mouse_scrolled_pre(&self, host: &dyn ClientHost, event: &mut ScreenMouseScrolledPreEvent<'_>) -> Flow {
        if host.mod_screen() != Some(ID) {
            return Flow::Continue;
        }
        let dy = event.scroll[1] as f32;
        with_view(|v| {
            let max = (v.content_h - v.area[3]).max(0.0);
            v.scroll = (v.scroll - dy * 20.0).clamp(0.0, max);
        });
        Flow::Cancel
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const PANEL: &str = r#"{c: {armorer: 0, butcher: 0, cartographer: 0, cleric: 0, farmer: 2, fisherman: 1, fletcher: 0, leatherworker: 0, librarian: 1, mason: 0, shepherd: 0, toolsmith: 0, weaponsmith: 0}, days: 2, done: 0, have: 3, homeless: 0, level: 1, name: "Brook", r: 28, req: 1, tr: 0, villagers: 4, workers: 4, g: 3, st: 1, su: 5, cs: 0, cd: 0, x: 12, y: 64, z: -8}"#;

    #[test]
    fn reads_the_panel_view() {
        let p = parse_panel(PANEL).unwrap();
        assert_eq!(p.name, "Brook");
        assert_eq!((p.level, p.villagers, p.days, p.req, p.have), (1, 4, 2, 1, 3));
        assert_eq!(p.bell, [12, 64, -8]);
        assert_eq!((p.guards, p.store, p.store_used), (3, true, 5));
        let farmer = JOBS.iter().position(|j| j.id == "farmer").unwrap();
        assert_eq!(p.counts[farmer], 2);
        assert_eq!(p.main_job(), Some(farmer));
        assert_eq!(p.request().map(|r| r.label), Some(REQUESTS[0].label));
        assert_eq!(p.rolls(farmer, 2), 2 * 2 * LEVELS[0].per_day);
    }

    #[test]
    fn reads_the_offer_view() {
        let o = parse_offer(r#"{dir: "north-east", dist: 12, kind: 1, n: 4, r: 32, style: 2, x: 30, y: 70, z: -15}"#).unwrap();
        assert_eq!((o.kind, o.villagers, o.radius, o.dist), (1, 4, 32, 12));
        assert_eq!(o.style_label(), STYLES[1]);
        assert_eq!(parse_offer("{kind: 2}").unwrap().style_label(), STYLES[0]);
        assert_eq!(o.dir, "north-east");
        assert_eq!(o.spot, [30, 70, -15]);
    }

    #[test]
    fn describes_what_an_action_did() {
        let before = parse_panel(PANEL).unwrap();
        let mut after = before.clone();
        after.days = 0;
        let (text, _) = describe(Some(ACT_COLLECT), Some(&before), UI_PANEL, Some(&after)).unwrap();
        assert_eq!(text, "Collected 2 days of work: the goods are at your feet");
        after.stored = 4;
        let (text, _) = describe(Some(ACT_COLLECT), Some(&before), UI_PANEL, Some(&after)).unwrap();
        assert_eq!(text, "Collected 2 days of work: 4 stacks in the storehouse");
        after.dropped = 2;
        let (text, colour) = describe(Some(ACT_COLLECT), Some(&before), UI_PANEL, Some(&after)).unwrap();
        assert_eq!((text.as_str(), colour), ("Collected 2 days of work: 4 in the storehouse; it is full, 2 at your feet", GOLD));
        let mut delivered = before.clone();
        delivered.done = 1;
        delivered.req = 0;
        let (text, _) = describe(Some(ACT_DELIVER), Some(&before), UI_PANEL, Some(&delivered)).unwrap();
        assert!(text.starts_with("Delivered "), "{text}");
        let mut grown = before.clone();
        grown.level = 2;
        let (text, _) = describe(Some(ACT_DELIVER), Some(&before), UI_PANEL, Some(&grown)).unwrap();
        assert_eq!(text, format!("Brook grew into a {}!", LEVELS[1].label));
        let (text, colour) = describe(Some(ACT_STAND), None, NOTES[1].0, None).unwrap();
        assert_eq!((text.as_str(), colour), (NOTES[1].1, RED_TEXT));
        assert!(describe(None, Some(&before), UI_PANEL, Some(&before)).is_none());
    }

    #[test]
    fn done_closes_and_views_open() {
        with_view(|v| {
            assert_eq!(apply_state(v, UI_PANEL, PANEL), Some(true));
            assert_eq!(v.screen, Screen::Panel);
            assert_eq!(apply_state(v, UI_PROPOSAL, r#"{kind: 3, n: 3, r: 24}"#), Some(true));
            assert_eq!(v.screen, Screen::Offer);
            assert_eq!(apply_state(v, UI_DONE, ""), Some(false));
            assert_eq!(apply_state(v, NOTES[0].0, ""), None);
            assert_eq!(v.notice.as_ref().map(|n| n.0.as_str()), Some(NOTES[0].1));
        });
    }

    #[test]
    fn the_window_fits_small_and_large_guis() {
        for size in [[320.0, 200.0], [427.0, 240.0], [640.0, 360.0], [960.0, 540.0]] {
            let [x, y, w, h] = window(size);
            assert!(x >= 0.0 && y >= 0.0 && x + w <= size[0] && y + h <= size[1], "{size:?}");
            // The tab area as draw_panel lays it out.
            let area = (y + h - FOOTER_H - 4.0) - (y + HEADER_H + 2.0 + TABS_H + 6.0);
            assert!(area > 60.0, "{size:?}: {area}");
            // At 1280×720 GUI scale 3 (427×240), the first 4 levels fit and 5–6 scroll; larger GUIs show all levels.
            if size[1] >= 360.0 {
                assert!(LEVELS.len() as f32 * LEVEL_ROW_H <= area + 4.0, "{size:?}: {area}");
            } else if size[1] >= 240.0 {
                assert!(4.0 * LEVEL_ROW_H <= area + 4.0, "{size:?}: {area}");
            }
        }
    }

    /// The view of a village that uses everything, with long numbers.
    fn managed(level: i32) -> String {
        let per_job = |f: &dyn Fn(usize) -> i32| JOBS.iter().enumerate().map(|(j, job)| format!("{}: {}", job.id, f(j))).collect::<Vec<_>>().join(", ");
        let stock: Vec<String> = (0..TRADES.len()).map(|i| format!("t{i}: {}", if i == 1 { -1 } else { i as i32 * 700 })).collect();
        format!(
            r#"{{table: {TABLE}, c: {{{}}}, l: {{{}}}, f: {{{}}}, b: {{{}}}, route: {{{}}}, t: {{{}}}, cap: 162, spec: 1, mask: 5, refresh: 2, msg: 0, paid: 0, days: {}, done: 12, have: 13, homeless: 2, level: {level}, name: "Upper Willowbrook", r: 128, req: 11, tr: 1, villagers: 34, workers: 31, g: 3, st: 1, su: 145, cs: 0, cd: 0, x: -11234, y: 164, z: -18211}}"#,
            per_job(&|j| (j as i32 * 5) % 13),
            per_job(&|j| j as i32 % 4),
            per_job(&|j| j as i32 % 5),
            per_job(&|j| j as i32 % 3),
            per_job(&|j| j as i32 % 2),
            stock.join(", "),
            LEVELS[level as usize - 1].max_days,
        )
    }

    fn blank_view(raw: &str) -> View {
        let mut v = View {
            screen: Screen::Panel, panel: None, offer: None, tab: Tab::Overview, pick: Pick::default(), scroll: 0.0, area: [0.0; 4], content_h: 0.0,
            hits: Vec::new(), outbox: Vec::new(), greeted: true, confirm: None, pending: None, waited: 0, notice: None, frames: 10,
        };
        assert_eq!(apply_state(&mut v, UI_PANEL, raw), Some(true));
        v
    }

    #[test]
    fn button_codes_do_not_collide() {
        let mut codes: Vec<i32> = (ACT_COLLECT..=ACT_BORDER).chain([ACT_DECOR, ACT_UNMARK, ACT_STORAGE, ACT_EXCLUDE]).collect();
        codes.extend((0..JOBS.len()).flat_map(|j| (JOB_AUTO..=JOB_UNROUTE).map(move |o| job_code(j, o))));
        codes.extend((0..TRADES.len() as i32).flat_map(|i| [TRADE_BASE + i, BULK_BASE + i, BULK_BASE + BULK_MAX + i]));
        codes.extend((0..SPECIALTIES.len() as i32).map(|i| SPEC_BASE + i));
        let all = codes.len();
        codes.sort();
        codes.dedup();
        assert_eq!(codes.len(), all);
        assert!((0..JOBS.len()).all(|j| job_of(job_code(j, JOB_FOCUS)) == Some((j, JOB_FOCUS))));
        assert_eq!(trade_of(BULK_BASE + 2), Some((2, Some(BULK_TIMES))));
        assert_eq!(trade_of(BULK_BASE + BULK_MAX + 2), Some((2, None)));
        // A client cannot set a code no button has.
        for code in [0, -1, job_code(0, 8), job_code(JOBS.len(), 0), BULK_BASE + TRADES.len() as i32, SPEC_BASE + SPECIALTIES.len() as i32, i32::MIN, i32::MAX] {
            assert!(!is_button(code), "{code}");
        }
    }

    #[test]
    fn the_table_fits_the_tabs() {
        assert_eq!((YIELDS.len(), BENEFITS.len()), (LEVELS.len(), SPECIALTIES.len()));
        for (l, jobs) in YIELDS.iter().enumerate() {
            assert_eq!(jobs.len(), JOBS.len());
            for (j, goods) in jobs.iter().enumerate() {
                assert!(goods.len() >= JOBS[j].goods.len());
                assert!(JOBS[j].goods.iter().zip(*goods).all(|(a, b)| a.item == b.item), "level {} {}", l + 1, JOBS[j].id);
                let sum: f32 = (0..goods.len()).map(|i| chance(goods, i, 0)).sum();
                assert!((sum - 1.0).abs() < 1e-3, "level {} {}: {sum}", l + 1, JOBS[j].id);
            }
        }
    }

    #[test]
    fn risky_job_changes_wait_for_one_explicit_confirmation() {
        let mut v = blank_view(&managed(4));
        let code = job_code(3, JOB_LESS);
        assert!(job_warning(v.panel.as_ref().unwrap(), code).unwrap().contains("1 of 2"));
        apply_click(&mut v, Click::Act(code));
        apply_click(&mut v, Click::Act(code));
        assert!(v.outbox.is_empty());
        apply_click(&mut v, Click::Cancel);
        assert!(v.confirm.is_none() && v.outbox.is_empty());
        apply_click(&mut v, Click::Act(ACT_DECOR));
        apply_state(&mut v, UI_PANEL, &managed(4));
        apply_click(&mut v, Click::Confirm);
        assert!(v.outbox.is_empty());
        apply_click(&mut v, Click::Act(job_code(3, JOB_OFF)));
        apply_click(&mut v, Click::Confirm);
        apply_click(&mut v, Click::Confirm);
        assert_eq!(v.outbox, [Click::Act(job_code(3, JOB_OFF))]);
    }

    #[test]
    fn reads_the_job_and_trade_controls() {
        let raw = managed(4);
        // Horizon keeps 4096 bytes of a line.
        assert!(raw.len() < 3000, "{}", raw.len());
        let p = parse_panel(&raw).unwrap();
        assert_eq!((p.store_slots, p.spec, p.built, p.refresh), (162, 1, 5, 2));
        assert_eq!((p.plan(0).limit, p.plan(1).limit, p.plan(3).limit), (None, Some(0), Some(2)));
        assert_eq!((p.plan(2).focus, p.plan(2).bonus, p.plan(3).routed), (2, 2, true));
        // Trade 1 rotated out; the later levels are not on offer although the pack counts them.
        let offers: Vec<usize> = p.offers().iter().map(|o| o.0).collect();
        assert!(!offers.contains(&1) && offers.iter().all(|&i| TRADES[i].level <= 4) && !offers.is_empty());
        // Bonus rolls count per worker and day, under the cap.
        assert_eq!(p.rolls(1, 1), 0);
        assert_eq!(p.rolls(2, 1), p.level_data().per_day + 2);
        assert_eq!(p.rolls(2, 99), MAX_ROLLS_PER_JOB);
        assert!(p.can_collect());
        let mut idle = p;
        idle.counts.fill(0);
        idle.counts[1] = 1;
        assert!(!idle.can_collect());
    }

    #[test]
    fn another_pack_gets_no_controls() {
        let old = parse_panel(PANEL).unwrap();
        assert!(old.plans.is_none() && old.stock.is_none());
        assert_eq!(old.store_slots, STOREHOUSE_SLOTS);
        let raw = managed(3);
        let mismatch = parse_panel(&raw.replace("table:", "other:")).unwrap();
        assert!(mismatch.plans.is_none() && mismatch.stock.is_none());
        for (from, to) in [("t0: ", "t99: "), ("t0: 0, ", ""), ("t0: ", "t99: 1, t0: ")] {
            assert!(parse_panel(&raw.replacen(from, to, 1)).unwrap().stock.is_none(), "{from} {to}");
        }
        assert!(parse_panel(&raw.replacen("l: {farmer: ", "l: {baker: 1, farmer: ", 1)).unwrap().plans.is_none());
        // The Trades tab still opens the pack's own board; nothing buys by index.
        let v = drawn(PANEL, Tab::Trades, [427.0, 240.0]).0;
        assert!(v.hits.iter().any(|h| h.1 == Click::Act(ACT_TRADES)));
        assert!(v.hits.iter().all(|h| !matches!(h.1, Click::Act(c) if trade_of(c).is_some())));
    }

    #[test]
    fn a_focus_doubles_one_weight() {
        let good = |weight| Good { item: "wheat", min: 2, max: 4, percent: 0, weight, enchanted: false };
        let goods = [good(1), good(3), good(0)];
        assert_eq!(chance(&goods, 0, 0), 0.25);
        assert_eq!(chance(&goods, 0, 1), 0.4);
        assert_eq!(chance(&goods, 1, 1), 0.6);
        assert_eq!(chance(&goods, 2, 3), 0.0);
        assert_eq!(expected(&goods, 0, 1, 10), 12.0);
        assert_eq!((percent(0.004), percent(0.0), units(0.44), units(12.4)), ("<1%".into(), "0%".into(), "0.4".into(), "12".into()));
    }

    #[test]
    fn says_what_a_trade_costs_and_did() {
        let t = &TRADES[0];
        assert_eq!(affordable(t, t.cost * 5 - 1), 4);
        assert_eq!(affordable(t, i32::MAX), MAX_TRADES);
        assert_eq!(affordable(t, -1), 0);
        let mut p = parse_panel(&managed(4)).unwrap();
        (p.msg, p.paid) = (MSG_TRADED, 5);
        let five = format!("{}× {} → {}× {}", t.cost * 5, words(t.give), t.amount * 5, words(t.get));
        assert_eq!(describe(Some(BULK_BASE), Some(&p), UI_PANEL, Some(&p)), Some((format!("Traded {five}"), GREEN_TEXT)));
        p.paid = 3;
        let (text, colour) = describe(Some(BULK_BASE), Some(&p), UI_PANEL, Some(&p)).unwrap();
        assert!(text.starts_with("Traded 3 of 5 times: ") && colour == GOLD, "{text}");
        p.msg = MSG_GONE;
        assert_eq!(describe(Some(TRADE_BASE), Some(&p), UI_PANEL, Some(&p)).unwrap().1, RED_TEXT);
        // The message belongs to the act: a view the bell opened says nothing.
        assert!(describe(None, Some(&p), UI_PANEL, Some(&p)).is_none());
        assert!(describe(Some(ACT_PANEL), Some(&p), UI_PANEL, Some(&p)).is_none());
        p.msg = MSG_UPDATED;
        assert_eq!(describe(Some(job_code(3, JOB_MORE)), Some(&p), UI_PANEL, Some(&p)).unwrap().0, format!("{}: limit 2", JOBS[3].label));
        p.msg = MSG_FIXED;
        assert_eq!(describe(Some(ACT_DECOR), Some(&p), UI_PANEL, Some(&p)).unwrap().1, RED_TEXT);
    }

    #[test]
    fn an_answer_keeps_the_place_and_another_village_does_not() {
        let mut v = blank_view(&managed(4));
        apply_click(&mut v, Click::Tab(Tab::Trades));
        apply_click(&mut v, Click::Trade(2));
        v.scroll = 30.0;
        apply_state(&mut v, UI_PANEL, &managed(4).replace("msg: 0", "msg: 1"));
        assert_eq!((v.tab, v.pick.trade, v.scroll), (Tab::Trades, Some(2), 30.0));
        // Closed by "Find sites", and opened again.
        apply_state(&mut v, UI_DONE, "");
        apply_state(&mut v, UI_PANEL, &managed(4));
        assert_eq!((v.tab, v.pick.trade), (Tab::Trades, Some(2)));
        // The same name at another bell is another village.
        apply_state(&mut v, UI_PANEL, &managed(4).replace("y: 164", "y: 70"));
        assert_eq!((v.tab, v.pick, v.scroll), (Tab::Overview, Pick::default(), 0.0));
    }

    #[test]
    fn one_act_at_a_time() {
        let mut v = blank_view(&managed(4));
        apply_click(&mut v, Click::Act(BULK_BASE + BULK_MAX + 3));
        apply_click(&mut v, Click::Act(TRADE_BASE + 4));
        assert_eq!(v.outbox, [Click::Act(BULK_BASE + BULK_MAX + 3)]);
        assert_eq!(v.pick.trade, Some(3));
        v.outbox.clear();
        v.pending = Some(TRADE_BASE);
        apply_click(&mut v, Click::Act(TRADE_BASE));
        assert!(v.outbox.is_empty());
        // A server that never answers gives the buttons back.
        for _ in 0..=ANSWER_TICKS {
            wait_for_answer(&mut v, true);
        }
        assert!(v.pending.is_none() && v.notice.is_some());
        apply_click(&mut v, Click::Job(5));
        apply_click(&mut v, Click::Job(5));
        assert_eq!(v.pick.job, None);
    }

    // -------------------------------------------------------------- layout --

    /// A client with a camera and every item, and nothing else.
    struct TestHost(Mutex<Vec<String>>);
    impl mod_api::Host for TestHost {}
    mod_api::impl_host_areas!(TestHost, except(items));
    impl ClientHost for TestHost {}
    mod_api::impl_client_host_areas!(TestHost, except(client_view, screens));
    impl mod_api::prelude::ItemsHost for TestHost {
        fn item_key(&self, id: &mod_api::Identifier) -> Option<mod_api::ItemKey> {
            let mut seen = self.0.lock().unwrap();
            seen.push(id.to_string());
            // SAFETY: ItemKey is one u32 without a public constructor. The recorder only stores it.
            Some(unsafe { std::mem::transmute::<u32, mod_api::ItemKey>(seen.len() as u32 - 1) })
        }
    }
    impl mod_api::prelude::ClientViewClientHost for TestHost {
        fn camera(&self) -> Option<mod_api::Camera> {
            None
        }
    }
    impl mod_api::prelude::ScreensClientHost for TestHost {
        fn apply_screen_blur(&self) -> bool {
            true
        }
    }

    /// Records where text and items go. The widths are close to the game font's.
    struct Recorder {
        size: [f32; 2],
        clip: Option<[f32; 4]>,
        /// The rectangle, whether the scrolled area clips it, and the text (empty: an item).
        marks: Vec<([f32; 4], bool, String)>,
    }
    impl DrawContext for Recorder {
        fn size(&self) -> [f32; 2] {
            self.size
        }
        fn fill(&mut self, _: [f32; 4], _: u32) {}
        fn fill_gradient(&mut self, _: [f32; 4], _: u32, _: u32) {}
        fn item(&mut self, _: mod_api::ItemKey, [x, y]: [f32; 2], size: f32) -> bool {
            self.marks.push(([x, y, size, size], self.clip.is_some(), String::new()));
            true
        }
        fn text(&mut self, text: &str, [x, y]: [f32; 2], _: u32, _: bool) {
            let w = self.text_width(text);
            self.marks.push(([x, y, w, 8.0], self.clip.is_some(), text.to_owned()));
        }
        fn text_width(&self, text: &str) -> f32 {
            let width = |c| match c {
                'i' | '!' | '.' | ',' | ':' | '\'' | '·' => 2.0,
                'l' => 3.0,
                ' ' | 't' | 'I' => 4.0,
                'f' | 'k' | '(' | ')' => 5.0,
                '→' | '…' | '≈' | '✔' => 8.0,
                _ => 6.0,
            };
            text.chars().map(width).sum()
        }
        fn push_clip(&mut self, r: [f32; 4]) -> Result<(), mod_api::GuiClipRefusal> {
            self.clip = Some(r);
            Ok(())
        }
        fn pop_clip(&mut self) -> Result<(), mod_api::GuiClipRefusal> {
            self.clip = None;
            Ok(())
        }
    }

    fn draw_once(v: &mut View, size: [f32; 2]) -> Recorder {
        let mut d = Recorder { size, clip: None, marks: Vec::new() };
        draw(&mut d, &TestHost(Mutex::default()), [-1.0, -1.0], v);
        d
    }

    fn drawn(raw: &str, tab: Tab, size: [f32; 2]) -> (View, Recorder) {
        let mut v = blank_view(raw);
        v.tab = tab;
        let d = draw_once(&mut v, size);
        (v, d)
    }

    const SIZES: [[f32; 2]; 6] = [[320.0, 200.0], [320.0, 240.0], [427.0, 240.0], [480.0, 270.0], [640.0, 360.0], [960.0, 540.0]];

    #[test]
    fn no_text_overlaps_or_leaves_the_window() {
        let mut checked = 0;
        for size in SIZES {
            for raw in [PANEL.to_owned(), managed(1), managed(4), managed(LEVELS.len() as i32)] {
                for (tab, _) in TABS {
                    // Every row a tab can open, one at a time.
                    let picks = match tab {
                        Tab::Jobs => (0..JOBS.len()).map(|j| Pick { job: Some(j), trade: None }).collect(),
                        Tab::Trades => (0..TRADES.len()).map(|i| Pick { job: None, trade: Some(i) }).collect(),
                        _ => vec![Pick::default()],
                    };
                    for pick in picks {
                        let mut v = blank_view(&raw);
                        (v.tab, v.pick) = (tab, pick);
                        v.notice = Some(("Traded 3 of 5 times: 48× copper ingot → 48× redstone".to_owned(), GOLD, NOTICE_FRAMES));
                        let d = draw_once(&mut v, size);
                        let at = format!("{size:?} {tab:?} {pick:?}");
                        let [x, _, w, _] = window(size);
                        for (k, (a, clipped, text)) in d.marks.iter().enumerate() {
                            assert!(a[0] >= x && a[0] + a[2] <= x + w, "{at}: {text:?} {a:?} leaves the window");
                            for (b, _, other) in d.marks[..k].iter().filter(|m| m.1 == *clipped) {
                                let apart = a[0] >= b[0] + b[2] || b[0] >= a[0] + a[2] || a[1] >= b[1] + b[3] || b[1] >= a[1] + a[3];
                                assert!(apart, "{at}: {text:?} {a:?} is on {other:?} {b:?}");
                                checked += 1;
                            }
                        }
                    }
                }
            }
        }
        assert!(checked > 100_000, "{checked}");
    }

    #[test]
    fn every_tab_and_control_stays_reachable() {
        for size in SIZES {
            let (v, _) = drawn(&managed(4), Tab::Overview, size);
            for (tab, _) in TABS {
                assert!(v.hits.iter().any(|h| h.1 == Click::Tab(tab)), "{size:?} {tab:?}");
            }
            for click in [Click::Act(ACT_BUILDINGS), Click::Act(ACT_BORDER), Click::Close] {
                assert!(v.hits.iter().any(|h| h.1 == click), "{size:?} {click:?}");
            }
            // Scrolled content must not take clicks outside its area.
            let mut v = blank_view(&managed(4));
            (v.tab, v.scroll) = (Tab::Jobs, 60.0);
            draw_once(&mut v, size);
            let [ax, ay, aw, ah] = v.area;
            for (r, click) in v.hits.iter().filter(|h| matches!(h.1, Click::Job(_)) || matches!(h.1, Click::Act(c) if job_of(c).is_some())) {
                assert!(r[0] >= ax && r[1] >= ay && r[0] + r[2] <= ax + aw && r[1] + r[3] <= ay + ah + 0.01, "{size:?} {click:?} {r:?}");
            }
        }
    }

    #[test]
    fn bulk_buttons_need_the_goods_and_show_the_totals() {
        let t = &TRADES[0];
        let raw = managed(4).replace("t0: 0", &format!("t0: {}", t.cost * 5 - 1));
        let (v, d) = drawn(&raw, Tab::Trades, [960.0, 540.0]);
        let live = |code: i32| v.hits.iter().any(|h| h.1 == Click::Act(code));
        assert!(live(TRADE_BASE) && !live(BULK_BASE) && live(BULK_BASE + BULK_MAX));
        for line in [deal(t, 4), format!("{}, missing 1", deal(t, 5))] {
            assert!(d.marks.iter().any(|m| m.2 == line), "{line}");
        }
    }
}
