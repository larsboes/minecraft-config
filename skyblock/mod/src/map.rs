//! The Quest Map: chapters on the left, the quests of one as a tree, and a window with tasks and rewards.
//! The arrangement follows quest books such as FTB Quests. Nothing of them is used. It opens in place of the
//! achievements screen, because every quest is an achievement.
//! The server sends the player's state when the map opens and after each click. Nothing runs while it is closed.
use mod_api::{
    ClientHost, DrawContext, Identifier, ItemKey, ItemStack, PayloadCodec, PayloadId,
    PermissionLevel, PlayerRef, Registrar, ServerHost, SoundPlay, Text, ToClient, ToServer,
};
use std::sync::{Mutex, OnceLock};

pub struct Step {
    item: &'static str,
    had: &'static str,
    does: &'static str,
    tip: &'static str,
}
pub struct Quest {
    id: &'static str,
    parent: &'static str,
    /// Not on the way to the last block.
    side: bool,
    /// Every step counts, not only the last one.
    all: bool,
    chapter: usize,
    item: &'static str,
    title: &'static str,
    how: &'static str,
    /// The place on the chapter's page, in steps.
    at: [f32; 2],
    /// Much depends on it.
    big: bool,
    xp: u32,
    coins: u32,
    /// Only one of the rewards.
    choose: bool,
    reward: &'static [(&'static str, u32)],
    learn: &'static [&'static str],
    steps: &'static [Step],
}
pub struct Chapter {
    title: &'static str,
    item: &'static str,
    side: bool,
}
pub struct Offer {
    id: &'static str,
    item: &'static str,
    /// Empty for the item's own name.
    name: &'static str,
    count: u32,
    price: i32,
    /// The quest that opens it, or empty.
    after: &'static str,
}
include!("quests.generated.rs");

const ID: &str = "sky_trees";
const READY: u8 = 1;
const CLAIMED: u8 = 2;

/// What the player clicked: empty to look, a quest id to claim, `id.n` to claim its reward `n`, `*` for all, `@id` for a goal, `$id` to buy, `-` for the bar.
#[derive(PayloadCodec)]
struct Ask {
    what: String,
}
/// One byte per quest and one per step, in the order of the tables.
#[derive(PayloadCodec)]
struct State {
    open: bool,
    /// Whether the goal is shown at the top of the screen.
    bar: bool,
    coins: i32,
    goal: i32,
    /// The quest to show, or -1.
    show: i32,
    quests: Vec<u8>,
    steps: Vec<u8>,
}
static ASK: OnceLock<ToServer<Ask>> = OnceLock::new();
static STATE: OnceLock<ToClient<State>> = OnceLock::new();

pub fn register(registrar: &mut dyn Registrar) {
    let mut payloads = registrar.payload_handlers();
    let mut view = payloads.registrar("1");
    let ask = view.play_to_server_typed::<Ask>(PayloadId("sky_trees:ask".into()), |ask, cx| {
        let player = cx.player().map_err(|e| format!("{e:?}"))?;
        let host = cx.server_host().map_err(|e| format!("{e:?}"))?;
        act(host, player, &ask.what);
        send(host, player, false, None);
        Ok(())
    });
    let state = view.play_to_client_typed::<State>(PayloadId("sky_trees:quests".into()), |state, _| {
        let mut ui = UI.lock().unwrap();
        if state.open {
            ui.wanted = OPEN_TRIES;
        }
        ui.goal = usize::try_from(state.goal - 1).ok();
        if let Ok(quest) = usize::try_from(state.show) {
            ui.show = Some(quest);
        }
        ui.bar = state.bar;
        ui.coins = state.coins;
        ui.quests = state.quests;
        ui.steps = state.steps;
        if std::mem::take(&mut ui.stale) {
            ui.recipe_cache.clear();
            ui.restart();
        }
        Ok(())
    });
    let _ = ASK.set(ask);
    let _ = STATE.set(state);
}

// ------------------------------------------------------------- server --

fn run(host: &mut dyn ServerHost, player: PlayerRef, function: &str) {
    let line = format!("function skyblock:quests/{function}");
    player.entity().run_command_silent(host, &line, PermissionLevel::Gamemasters);
}

/// Only names from the tables reach a command.
pub fn act(host: &mut dyn ServerHost, player: PlayerRef, ask: &str) {
    let quest = |id: &str| QUESTS.iter().find(|q| q.id == id);
    run(host, player, "sync");
    match ask {
        "" => {}
        "*" => run(host, player, "claim_all"),
        "-" => run(host, player, "toggle_bar"),
        _ => {
            if let Some(q) = ask.strip_prefix('@').and_then(quest) {
                run(host, player, &format!("pick/{}", q.id));
            } else if let Some(o) = ask.strip_prefix('$').and_then(|id| OFFERS.iter().find(|o| o.id == id)) {
                run(host, player, &format!("buy/{}", o.id));
            } else if let Some((q, n)) = ask.split_once('.').and_then(|(id, n)| Some((quest(id)?, n.parse::<usize>().ok()?))) {
                if q.choose && n < q.reward.len() {
                    run(host, player, &format!("claim/{}/{n}", q.id));
                }
            } else if let Some(q) = quest(ask).filter(|q| !q.choose) {
                run(host, player, &format!("claim/{}", q.id));
            }
        }
    }
}

/// The quest `id`, if the player must choose its reward on the map.
pub fn chooses(id: &str) -> Option<usize> {
    QUESTS.iter().position(|q| q.id == id && q.choose)
}

pub fn send(host: &mut dyn ServerHost, player: PlayerRef, open: bool, show: Option<usize>) {
    run(host, player, "find");
    let Some(name) = player.profile(&*host).map(|p| p.name) else {
        return;
    };
    let goal = host.scoreboard_score("#goal", "sq.calc").unwrap_or(0);
    let bar = host.scoreboard_score(&name, "sq.bar") != Some(1);
    let coins = host.scoreboard_score(&name, "sq.coins").unwrap_or(0);
    let quests = QUESTS
        .iter()
        .map(|q| host.scoreboard_score(&name, &format!("sq.{}", q.id)).unwrap_or(0) as u8)
        .collect();
    let mut steps = Vec::new();
    for step in QUESTS.iter().flat_map(|q| q.steps) {
        let had = Identifier::parse(&format!("skyblock:had/{}", step.had))
            .ok()
            .and_then(|id| player.advancement_progress(host, &id))
            .is_some_and(|p| p.done);
        steps.push(u8::from(had));
    }
    if let Some(wire) = STATE.get() {
        let _ = wire.send(host, player, &State { open, bar, coins, goal, show: show.map_or(-1, |q| q as i32), quests, steps });
    }
}

// ------------------------------------------------------------- client --

/// A dialog or the chat may still be closing when the server's answer arrives.
const OPEN_TRIES: u32 = 40;
const GAP: f32 = 8.0;
const LINE: f32 = 10.0;
/// Between two quests on a page, at zoom 1.
const PITCH: [f32; 2] = [46.0, 38.0];
const ZOOM: [f32; 2] = [0.5, 2.0];
/// A press that moves less than this is a click.
const STEADY: f32 = 4.0;
const WHITE: u32 = 0xffff_ffff;
const GRAY: u32 = 0xffa8_a8a8;
const YELLOW: u32 = 0xffff_dd55;
const GREEN: u32 = 0xff6b_e36b;
const AQUA: u32 = 0xff6f_e0ff;
const GOLD: u32 = 0xffff_c040;
const PANEL: u32 = 0xff24_2730;
const EDGE: u32 = 0xff0f_1116;
const COIN: &str = "minecraft:gold_nugget";

#[derive(Clone, Copy, PartialEq)]
enum Page {
    Chapter(usize),
    Shop,
}
#[derive(Clone, PartialEq)]
enum Click {
    Page(Page),
    Quest(usize),
    Item(String),
    Back,
    Close,
    /// The window is in the way of what lies behind it.
    Nothing,
    Ask(String),
}
/// A recipe as the page draws it. A cell holds every item that fits.
#[derive(Clone)]
struct Shown {
    label: String,
    cells: Vec<Vec<ItemKey>>,
    result: ItemKey,
    count: u32,
}
/// The parts that scroll.
const SIDEBAR: usize = 0;
const SHOP: usize = 1;
const WINDOW: usize = 2;

struct Ui {
    wanted: u32,
    /// Just opened: what is shown is older than the next answer.
    stale: bool,
    close: bool,
    bar: bool,
    coins: i32,
    goal: Option<usize>,
    /// The quest to show when the map opens.
    show: Option<usize>,
    quests: Vec<u8>,
    steps: Vec<u8>,
    page: Page,
    /// The quest in the window.
    quest: Option<usize>,
    /// The items opened from the quest, the last one on top.
    items: Vec<String>,
    recipes: Option<Vec<Shown>>,
    recipe_cache: Vec<(String, Vec<Shown>)>,
    asks: Vec<String>,
    /// The middle of the page, in pixels from the middle of its first quest.
    pan: [f32; 2],
    zoom: f32,
    /// Show the whole chapter at the next frame.
    fit: bool,
    /// How far the mouse went since the button was pressed.
    pressed: Option<f32>,
    scroll: [f32; 3],
    /// How far each part can scroll, measured while drawing.
    reach: [f32; 3],
    /// The height of what the window shows.
    tall: f32,
    split: f32,
    size: [f32; 2],
    hits: Vec<([f32; 4], Click)>,
}
impl Ui {
    /// Shows the page of the goal.
    fn restart(&mut self) {
        let show = self.show.take();
        self.page = Page::Chapter(show.or(self.goal).map_or(0, |q| QUESTS[q].chapter));
        self.fit = true;
        self.shut();
        self.quest = show;
    }
    fn shut(&mut self) {
        self.quest = None;
        self.items.clear();
        self.recipes = None;
    }
    fn state(&self, quest: usize) -> u8 {
        self.quests.get(quest).copied().unwrap_or(0)
    }
    /// The quest before this one is not done yet. Its steps count all the same.
    fn early(&self, quest: usize) -> bool {
        self.state(quest) == 0 && parent(quest).is_some_and(|p| self.state(p) == 0)
    }
    /// The first step that is still open.
    fn next_step(&self, quest: usize) -> Option<&'static Step> {
        let first = first_step(quest);
        let open = |(n, _): &(usize, &Step)| self.steps.get(first + n) != Some(&1);
        QUESTS[quest].steps.iter().enumerate().find(open).map(|(_, step)| step)
    }
    /// The part of the screen beside the sidebar.
    fn canvas(&self) -> [f32; 4] {
        [self.split, 0.0, self.size[0] - self.split, self.size[1]]
    }
    /// The middle of a quest on the screen.
    fn middle(&self, quest: usize) -> [f32; 2] {
        let [x, y, w, h] = self.canvas();
        let [column, row] = QUESTS[quest].at;
        [
            x + w / 2.0 + (column * PITCH[0]) * self.zoom - self.pan[0],
            y + h / 2.0 + (row * PITCH[1]) * self.zoom - self.pan[1],
        ]
    }
    fn fit(&mut self, chapter: usize) {
        let far = |axis: usize| in_chapter(chapter).map(|q| QUESTS[q].at[axis]).fold(0.0, f32::max);
        let [_, _, w, h] = self.canvas();
        let [wide, high] = [far(0) * PITCH[0], far(1) * PITCH[1]];
        self.zoom = ((w - 50.0) / (wide + 1.0)).min((h - 100.0) / (high + 1.0)).clamp(ZOOM[0], 1.25);
        self.pan = [wide * self.zoom / 2.0, high * self.zoom / 2.0];
        self.fit = false;
    }
}
fn in_chapter(chapter: usize) -> impl Iterator<Item = usize> {
    (0..QUESTS.len()).filter(move |q| QUESTS[*q].chapter == chapter)
}
fn parent(quest: usize) -> Option<usize> {
    QUESTS.iter().position(|q| q.id == QUESTS[quest].parent)
}
/// Where the quest's steps begin in [`State::steps`].
fn first_step(quest: usize) -> usize {
    static OFFSETS: OnceLock<Vec<usize>> = OnceLock::new();
    let offsets = OFFSETS.get_or_init(|| {
        let mut total = 0;
        QUESTS
            .iter()
            .map(|q| {
                let start = total;
                total += q.steps.len();
                start
            })
            .collect()
    });
    offsets.get(quest).copied().unwrap_or(0)
}
static UI: Mutex<Ui> = Mutex::new(Ui {
    wanted: 0,
    stale: false,
    close: false,
    bar: true,
    coins: 0,
    goal: None,
    show: None,
    quests: Vec::new(),
    steps: Vec::new(),
    page: Page::Chapter(0),
    quest: None,
    items: Vec::new(),
    recipes: None,
    recipe_cache: Vec::new(),
    asks: Vec::new(),
    pan: [0.0; 2],
    zoom: 1.0,
    fit: true,
    pressed: None,
    scroll: [0.0; 3],
    reach: [0.0; 3],
    tall: 0.0,
    split: 0.0,
    size: [0.0; 2],
    hits: Vec::new(),
});

pub fn is_open(host: &dyn ClientHost) -> bool {
    host.mod_screen() == Some(ID)
}

/// The map opens in place of another screen: ask for the state.
pub fn opening() {
    let mut ui = UI.lock().unwrap();
    ui.stale = true;
    ui.asks.push(String::new());
}

pub fn tick(host: &mut dyn ClientHost) {
    let mut ui = UI.lock().unwrap();
    if ui.wanted == 0 && !ui.close && ui.asks.is_empty() {
        return;
    }
    let asks = std::mem::take(&mut ui.asks);
    let close = std::mem::take(&mut ui.close);
    let wanted = ui.wanted > 0;
    ui.wanted = ui.wanted.saturating_sub(1);
    // The calls below can run this mod's own hooks.
    drop(ui);
    for what in asks {
        if let Some(wire) = ASK.get() {
            let _ = wire.send(host, &Ask { what });
        }
    }
    if close {
        host.mod_screen_close(ID);
    }
    if wanted && (is_open(host) || host.mod_screen_open(ID)) {
        let mut ui = UI.lock().unwrap();
        ui.wanted = 0;
        ui.restart();
    }
}

pub fn close() {
    UI.lock().unwrap().close = true;
}

pub fn fit() {
    UI.lock().unwrap().fit = true;
}

/// Escape closes the window first. False when there is none.
pub fn back() -> bool {
    let mut ui = UI.lock().unwrap();
    let open = ui.quest.is_some() || !ui.items.is_empty();
    if ui.items.pop().is_none() {
        ui.quest = None;
    }
    ui.recipes = None;
    ui.scroll[WINDOW] = 0.0;
    open
}

/// The part below the mouse that scrolls, None for the page of a chapter.
fn part(ui: &Ui, mouse: [f32; 2]) -> Option<usize> {
    if mouse[0] < ui.split {
        Some(SIDEBAR)
    } else if ui.quest.is_some() || !ui.items.is_empty() {
        Some(WINDOW)
    } else if ui.page == Page::Shop {
        Some(SHOP)
    } else {
        None
    }
}

pub fn scroll(mouse: [f32; 2], by: f32) {
    let mut ui = UI.lock().unwrap();
    if let Some(part) = part(&ui, mouse) {
        ui.scroll[part] = (ui.scroll[part] - by * 20.0).clamp(0.0, ui.reach[part]);
        return;
    }
    let zoom = (ui.zoom * 1.12_f32.powf(by.clamp(-3.0, 3.0))).clamp(ZOOM[0], ZOOM[1]);
    let [x, y, w, h] = ui.canvas();
    let from = [mouse[0] - x - w / 2.0, mouse[1] - y - h / 2.0];
    // What lies below the mouse stays there.
    for axis in 0..2 {
        ui.pan[axis] = (ui.pan[axis] + from[axis]) * zoom / ui.zoom - from[axis];
    }
    ui.zoom = zoom;
}

pub fn press() {
    UI.lock().unwrap().pressed = Some(0.0);
}

pub fn drag(mouse: [f32; 2], by: [f32; 2]) {
    let mut ui = UI.lock().unwrap();
    let Some(gone) = ui.pressed else { return };
    ui.pressed = Some(gone + by[0].abs() + by[1].abs());
    if let Some(part) = part(&ui, mouse) {
        ui.scroll[part] = (ui.scroll[part] - by[1]).clamp(0.0, ui.reach[part]);
    } else {
        ui.pan = [ui.pan[0] - by[0], ui.pan[1] - by[1]];
    }
}

pub fn release(host: &dyn ClientHost, mouse: [f32; 2]) {
    let mut ui = UI.lock().unwrap();
    if ui.pressed.take().is_none_or(|gone| gone >= STEADY) {
        return;
    }
    let hit = ui.hits.iter().rev().find(|(r, _)| inside(*r, mouse));
    let Some(click) = hit.map(|(_, c)| c.clone()).filter(|c| *c != Click::Nothing) else {
        return;
    };
    let _ = host.play_local_sound(&SoundPlay::ui("minecraft:ui.button.click"), 0);
    match click {
        Click::Page(page) => {
            ui.page = page;
            ui.fit = true;
            ui.shut();
        }
        Click::Quest(q) => {
            if ui.page != Page::Chapter(QUESTS[q].chapter) {
                ui.page = Page::Chapter(QUESTS[q].chapter);
                ui.fit = true;
            }
            ui.quest = Some(q);
            ui.items.clear();
        }
        Click::Item(id) => {
            if ui.items.last() == Some(&id) {
                return;
            }
            ui.items.push(id);
        }
        Click::Back => {
            ui.items.pop();
        }
        Click::Close => ui.shut(),
        Click::Nothing => {}
        Click::Ask(what) => {
            ui.asks.push(what);
            return;
        }
    }
    ui.recipes = None;
    ui.scroll[WINDOW] = 0.0;
}

fn inside([x, y, w, h]: [f32; 4], [mx, my]: [f32; 2]) -> bool {
    (x..x + w).contains(&mx) && (y..y + h).contains(&my)
}
fn key(host: &dyn ClientHost, id: &str) -> Option<ItemKey> {
    Identifier::parse(id).ok().and_then(|id| host.item_key(&id))
}
fn name(host: &dyn ClientHost, item: ItemKey) -> String {
    ItemStack::new(item, 1).map(|s| host.hover_name(&s)).unwrap_or_default()
}

/// Draws one part of the screen from the top down and collects what can be clicked.
struct Pen<'a> {
    draw: &'a mut dyn DrawContext,
    x: f32,
    y: f32,
    w: f32,
    view: [f32; 4],
    mouse: [f32; 2],
    hits: Vec<([f32; 4], Click)>,
    tooltip: Vec<String>,
}
impl Pen<'_> {
    fn visible(&self, [_, y, _, h]: [f32; 4]) -> bool {
        y + h > self.view[1] && y < self.view[1] + self.view[3]
    }
    fn hover(&self, r: [f32; 4]) -> bool {
        inside(self.view, self.mouse) && inside(r, self.mouse)
    }
    /// Only the part that can be seen takes a click.
    fn hit(&mut self, [x, y, w, h]: [f32; 4], click: Click) {
        let [vx, vy, vw, vh] = self.view;
        let (left, top) = (x.max(vx), y.max(vy));
        let (right, bottom) = ((x + w).min(vx + vw), (y + h).min(vy + vh));
        if right > left && bottom > top {
            self.hits.push(([left, top, right - left, bottom - top], click));
        }
    }
    fn text(&mut self, text: &str, indent: f32, color: u32) {
        let width = self.w - indent;
        for paragraph in text.split('\n') {
            let mut line = String::new();
            for word in paragraph.split(' ') {
                let longer = if line.is_empty() { word.to_string() } else { format!("{line} {word}") };
                if !line.is_empty() && self.draw.text_width(&longer) > width {
                    self.line(&line, indent, color);
                    line = word.to_string();
                } else {
                    line = longer;
                }
            }
            self.line(&line, indent, color);
        }
    }
    fn line(&mut self, text: &str, indent: f32, color: u32) {
        if self.visible([self.x, self.y, self.w, LINE]) {
            self.draw.text(text, [self.x + indent, self.y], color, true);
        }
        self.y += LINE;
    }
    fn icon(&mut self, host: &dyn ClientHost, item: &str, at: [f32; 2], size: f32) {
        if let Some(item) = key(host, item) {
            self.draw.item(item, at, size);
        }
    }
    fn count(&mut self, count: u32, [x, y]: [f32; 2]) {
        if count > 1 {
            let n = count.to_string();
            let x = x + 18.0 - self.draw.text_width(&n);
            self.draw.text(&n, [x, y + 10.0], WHITE, true);
        }
    }
    /// An item on a slot. A click opens its page.
    fn slot(&mut self, host: &dyn ClientHost, item: ItemKey, at: [f32; 2], count: u32) {
        let r = [at[0], at[1], 18.0, 18.0];
        if !self.visible(r) {
            return;
        }
        let over = self.hover(r);
        self.draw.fill(r, 0xff37_3737);
        self.draw.fill([at[0] + 1.0, at[1] + 1.0, 17.0, 17.0], if over { 0xffb8_b8c8 } else { 0xff8b_8b8b });
        self.draw.item(item, [at[0] + 1.0, at[1] + 1.0], 16.0);
        self.count(count, at);
        if over {
            self.tooltip = vec![name(host, item)];
        }
        self.hit(r, Click::Item(item.id(host).to_string()));
    }
    /// The text, cut to the width.
    fn fit(&self, text: &str, width: f32) -> String {
        if self.draw.text_width(text) <= width {
            return text.into();
        }
        let mut short = String::new();
        for c in text.chars() {
            if self.draw.text_width(&format!("{short}{c}...")) > width {
                break;
            }
            short.push(c);
        }
        short + "..."
    }
    /// A box to tick, so its state can be seen.
    fn tick(&mut self, label: &str, on: bool, click: Click) {
        let r = [self.x, self.y, self.w, 11.0];
        if self.visible(r) {
            let color = if self.hover(r) { AQUA } else { WHITE };
            self.draw.fill([r[0], r[1], 9.0, 9.0], color);
            self.draw.fill([r[0] + 1.0, r[1] + 1.0, 7.0, 7.0], EDGE);
            if on {
                self.draw.fill([r[0] + 2.0, r[1] + 2.0, 5.0, 5.0], GREEN);
            }
            self.draw.text(&format!("{label}: {}", if on { "on" } else { "off" }), [r[0] + 14.0, r[1]], color, true);
            self.hit(r, click);
        }
        self.y += 14.0;
    }
    fn button(&mut self, label: &str, click: Click) {
        let r = [self.x, self.y, self.w.min(200.0), 18.0];
        if self.visible(r) {
            let over = self.hover(r);
            let _ = self.draw.widget_button(r, &Text::literal(label), true, over);
            self.hit(r, click);
        }
        self.y += 22.0;
    }
    /// A row that opens another quest.
    fn link(&mut self, host: &dyn ClientHost, quest: usize, before: &str) {
        let r = [self.x, self.y, self.w, 18.0];
        if self.visible(r) {
            let color = if self.hover(r) { AQUA } else { WHITE };
            self.icon(host, QUESTS[quest].item, [r[0], r[1]], 16.0);
            let extra = if QUESTS[quest].side { "  (optional)" } else { "" };
            self.draw.text(&format!("{before}{}{extra}", QUESTS[quest].title), [r[0] + 21.0, r[1] + 4.0], color, true);
            self.hit(r, Click::Quest(quest));
        }
        self.y += 19.0;
    }
    /// A plate with cut corners, `big` ones pointed like a hexagon.
    fn plate(&mut self, [x, y]: [f32; 2], half: f32, big: bool, color: u32) {
        let cut = if big { half } else { half * 0.45 };
        let flat = if big { half * 0.5 } else { half };
        let (l, r, t, b) = (x - half, x + half, y - half, y + half);
        if big {
            self.draw.quad([[l, y - flat], [x, t - half * 0.1], [r, y - flat], [r, y - flat]], color);
            self.draw.quad([[l, y - flat], [r, y - flat], [r, y + flat], [l, y + flat]], color);
            self.draw.quad([[l, y + flat], [r, y + flat], [x, b + half * 0.1], [x, b + half * 0.1]], color);
        } else {
            self.draw.quad([[l + cut, t], [r - cut, t], [r, t + cut], [l, t + cut]], color);
            self.draw.quad([[l, t + cut], [r, t + cut], [r, b - cut], [l, b - cut]], color);
            self.draw.quad([[l, b - cut], [r, b - cut], [r - cut, b], [l + cut, b]], color);
        }
    }
    fn road(&mut self, from: [f32; 2], to: [f32; 2], wide: f32, color: u32) {
        let [dx, dy] = [to[0] - from[0], to[1] - from[1]];
        let long = dx.hypot(dy).max(1.0);
        let [nx, ny] = [-dy / long * wide / 2.0, dx / long * wide / 2.0];
        self.draw.quad([[from[0] - nx, from[1] - ny], [to[0] - nx, to[1] - ny], [to[0] + nx, to[1] + ny], [from[0] + nx, from[1] + ny]], color);
    }
}

pub fn render(host: &dyn ClientHost, draw: &mut dyn DrawContext, mouse: [f32; 2]) {
    let mut ui = UI.lock().unwrap();
    let ui = &mut *ui;
    let [w, h] = draw.size();
    if ui.size != [w, h] {
        ui.size = [w, h];
        ui.fit = true;
    }
    ui.split = (w * 0.3).clamp(120.0, 190.0);
    ui.hits.clear();
    let mut tooltip = Vec::new();
    let window = ui.quest.is_some() || !ui.items.is_empty();

    // The page. While the window is open the mouse belongs to it.
    let canvas = ui.canvas();
    draw.fill(canvas, 0xf230_333b);
    if draw.push_clip(canvas).is_ok() {
        let mouse = if window { [-1.0; 2] } else { mouse };
        let [x, _, wide, _] = canvas;
        let mut pen = Pen { draw: &mut *draw, x: x + GAP, y: GAP, w: wide - 2.0 * GAP, view: canvas, mouse, hits: Vec::new(), tooltip: Vec::new() };
        match ui.page {
            Page::Chapter(c) => {
                if ui.fit {
                    ui.fit(c);
                }
                chapter(host, ui, &mut pen, c);
            }
            Page::Shop => {
                pen.y -= ui.scroll[SHOP];
                let top = pen.y;
                shop(host, ui, &mut pen);
                ui.reach[SHOP] = (pen.y - top + 2.0 * GAP - h).max(0.0);
                ui.scroll[SHOP] = ui.scroll[SHOP].min(ui.reach[SHOP]);
            }
        }
        ui.hits.append(&mut pen.hits);
        tooltip.append(&mut pen.tooltip);
        let _ = draw.pop_clip();
    }

    let side = [0.0, 0.0, ui.split, h];
    draw.fill(side, PANEL);
    draw.fill([ui.split - 1.0, 0.0, 1.0, h], EDGE);
    if draw.push_clip(side).is_ok() {
        let top = GAP - ui.scroll[SIDEBAR];
        let mut pen = Pen { draw: &mut *draw, x: GAP, y: top, w: ui.split - 2.0 * GAP, view: side, mouse, hits: Vec::new(), tooltip: Vec::new() };
        sidebar(host, ui, &mut pen);
        ui.reach[SIDEBAR] = (pen.y - top + GAP - h).max(0.0);
        ui.scroll[SIDEBAR] = ui.scroll[SIDEBAR].min(ui.reach[SIDEBAR]);
        ui.hits.append(&mut pen.hits);
        tooltip.append(&mut pen.tooltip);
        let _ = draw.pop_clip();
    }

    if window {
        draw.fill(canvas, 0x9010_1218);
        ui.hits.push((canvas, Click::Close));
        popup(host, ui, draw, mouse, &mut tooltip);
    }
    if !tooltip.is_empty() {
        let lines: Vec<Text> = tooltip.iter().map(|line| Text::literal(line)).collect();
        let _ = draw.gui_tooltip(&lines, mouse);
    }
}

/// The chapters, the goal and the coins.
fn sidebar(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>) {
    let done = ui.quests.iter().filter(|s| **s > 0).count();
    pen.line(&format!("Quests  {done}/{}", QUESTS.len()), 0.0, YELLOW);
    pen.draw.fill([pen.x, pen.y, pen.w, 3.0], EDGE);
    pen.draw.fill([pen.x, pen.y, pen.w * done as f32 / QUESTS.len() as f32, 3.0], GREEN);
    pen.y += 7.0;
    if let Some(goal) = ui.goal {
        goal_card(host, ui, pen, goal);
    }
    let ready = |choose: bool| (0..QUESTS.len()).find(|q| ui.state(*q) == READY && QUESTS[*q].choose == choose);
    if ready(false).is_some() {
        pen.button("Claim all rewards", Click::Ask("*".into()));
    }
    if let Some(quest) = ready(true) {
        pen.button("Choose a reward", Click::Quest(quest));
    }
    entry(host, ui, pen, Page::Shop, COIN, "Shop", &ui.coins.to_string(), GOLD);
    for side in [false, true] {
        pen.y += 3.0;
        pen.line(if side { "On the side" } else { "The way up" }, 0.0, GRAY);
        pen.y += 1.0;
        for (c, chapter) in CHAPTERS.iter().enumerate().filter(|(_, c)| c.side == side) {
            let (all, done) = (in_chapter(c).count(), in_chapter(c).filter(|q| ui.state(*q) > 0).count());
            let color = if in_chapter(c).any(|q| ui.state(q) == READY) {
                GREEN
            } else if done == all {
                GOLD
            } else {
                GRAY
            };
            entry(host, ui, pen, Page::Chapter(c), chapter.item, chapter.title, &format!("{done}/{all}"), color);
        }
    }
    pen.y += 5.0;
    pen.tick("Goal in game", ui.bar, Click::Ask("-".into()));
    if pen.hover([pen.x, pen.y - 14.0, pen.w, 11.0]) {
        pen.tooltip = vec!["Shows the next step at the top while you play".into()];
    }
}

fn entry(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>, page: Page, item: &str, title: &str, note: &str, color: u32) {
    let r = [pen.x - 4.0, pen.y, pen.w + 8.0, 16.0];
    let over = pen.hover(r);
    if ui.page == page {
        pen.draw.fill(r, 0xff4a_5060);
    } else if over {
        pen.draw.fill(r, 0xff37_3c48);
    }
    if pen.visible(r) {
        pen.icon(host, item, [pen.x, pen.y + 2.0], 12.0);
        let wide = pen.draw.text_width(note);
        pen.draw.text(&pen.fit(title, pen.w - wide - 20.0), [pen.x + 16.0, pen.y + 4.0], if over { AQUA } else { WHITE }, true);
        pen.draw.text(note, [pen.x + pen.w - wide, pen.y + 4.0], color, true);
    }
    pen.hit(r, Click::Page(page));
    pen.y += 16.0;
}

/// The quests of a chapter as a tree. Drag to move it, scroll to zoom.
fn chapter(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>, chapter: usize) {
    for q in in_chapter(chapter) {
        let Some(p) = parent(q).filter(|p| QUESTS[*p].chapter == chapter) else {
            continue;
        };
        let (from, to) = (ui.middle(p), ui.middle(q));
        pen.road(from, to, 5.0 * ui.zoom, EDGE);
        let color = if ui.state(q) > 0 {
            0xffb0_8a30
        } else if ui.state(p) > 0 {
            0xff5f_b86a
        } else {
            0xff50_5563
        };
        pen.road(from, to, 3.0 * ui.zoom, color);
    }
    for q in in_chapter(chapter) {
        let quest = &QUESTS[q];
        let at = ui.middle(q);
        let half = if quest.big { 17.0 } else { 13.0 } * ui.zoom;
        let r = [at[0] - half, at[1] - half, 2.0 * half, 2.0 * half];
        if !pen.visible(r) || r[0] + r[2] < pen.view[0] || r[0] > pen.view[0] + pen.view[2] {
            continue;
        }
        let over = pen.hover(r);
        let border = if over {
            WHITE
        } else if ui.goal == Some(q) {
            AQUA
        } else if ui.state(q) == READY {
            GREEN
        } else if ui.state(q) == CLAIMED {
            GOLD
        } else {
            EDGE
        };
        let color = match ui.state(q) {
            CLAIMED => 0xff6b_5524,
            READY => 0xff2b_7a3c,
            _ => 0xff3f_4450,
        };
        pen.plate(at, half, quest.big, border);
        pen.plate(at, half - 1.5 * ui.zoom, quest.big, color);
        let size = if quest.big { 20.0 } else { 16.0 } * ui.zoom;
        pen.icon(host, quest.item, [at[0] - size / 2.0, at[1] - size / 2.0], size);
        if ui.early(q) {
            pen.plate(at, half - 1.5 * ui.zoom, quest.big, 0x6824_2730);
            lock(pen, [at[0] + half * 0.55, at[1] + half * 0.55], ui.zoom);
        }
        if over {
            pen.tooltip = vec![quest.title.into(), about(ui, q)];
        }
        pen.hit(r, Click::Quest(q));
    }
    let title = &CHAPTERS[chapter];
    pen.line(&format!("{}{}", title.title, if title.side { "  (optional)" } else { "" }), 0.0, YELLOW);
    pen.y = pen.view[3] - 14.0;
    pen.line("Drag to move, scroll to zoom, F to fit", 0.0, 0xff78_7e8c);
}

fn lock(pen: &mut Pen<'_>, [x, y]: [f32; 2], zoom: f32) {
    let mut bar = |r: [f32; 4], color| pen.draw.fill([x + r[0] * zoom, y + r[1] * zoom, r[2] * zoom, r[3] * zoom], color);
    bar([-3.0, -4.0, 6.0, 5.0], 0xffb8_bcc8);
    bar([-1.5, -2.5, 3.0, 3.0], PANEL);
    bar([-4.0, 0.0, 8.0, 6.0], 0xffb8_bcc8);
    bar([-0.75, 1.5, 1.5, 3.0], PANEL);
}

/// Everything that coins can buy.
fn shop(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>) {
    pen.icon(host, COIN, [pen.x, pen.y - 3.0], 14.0);
    pen.line(&format!("Shop: you have {} coins", ui.coins), 18.0, GOLD);
    pen.y += 2.0;
    pen.text("Every reward you claim pays coins.", 0.0, GRAY);
    pen.y += 5.0;
    let columns = (pen.w / 130.0).floor().max(1.0);
    let wide = (pen.w + 4.0) / columns;
    let top = pen.y;
    for (n, offer) in OFFERS.iter().enumerate() {
        let at = [pen.x + (n as f32 % columns) * wide, top + (n as f32 / columns).floor() * 32.0];
        let r = [at[0], at[1], wide - 4.0, 28.0];
        pen.y = r[1] + 32.0;
        if !pen.visible(r) {
            continue;
        }
        let waits = QUESTS.iter().position(|q| q.id == offer.after).filter(|q| ui.state(*q) == 0);
        let enough = ui.coins >= offer.price;
        let over = pen.hover(r);
        pen.draw.fill(r, if over && waits.is_none() && enough { AQUA } else { EDGE });
        pen.draw.fill([r[0] + 1.0, r[1] + 1.0, r[2] - 2.0, r[3] - 2.0], 0xff3f_4450);
        pen.icon(host, offer.item, [r[0] + 5.0, r[1] + 6.0], 16.0);
        pen.count(offer.count, [r[0] + 4.0, r[1] + 5.0]);
        let label = match key(host, offer.item) {
            Some(item) if offer.name.is_empty() => name(host, item),
            _ => offer.name.into(),
        };
        let shown = pen.fit(&label, r[2] - 32.0);
        pen.draw.text(&shown, [r[0] + 28.0, r[1] + 5.0], if waits.is_some() { GRAY } else { WHITE }, true);
        let (note, color) = match waits {
            Some(q) => (format!("After: {}", QUESTS[q].title), GRAY),
            None => (format!("{} {}", offer.price, if offer.price == 1 { "coin" } else { "coins" }), if enough { GOLD } else { 0xffe0_6060 }),
        };
        let note = pen.fit(&note, r[2] - 32.0);
        pen.draw.text(&note, [r[0] + 28.0, r[1] + 16.0], color, true);
        if over {
            let does = if waits.is_some() { "Finish the quest first. Click to see it" } else if enough { "Click to buy" } else { "Not enough coins" };
            pen.tooltip = vec![label, does.into()];
        }
        match waits {
            Some(q) => pen.hit(r, Click::Quest(q)),
            None if enough => pen.hit(r, Click::Ask(format!("${}", offer.id))),
            None => {}
        }
    }
}

/// One line on where the player stands with a quest.
fn about(ui: &Ui, quest: usize) -> String {
    match ui.state(quest) {
        CLAIMED => "Done".into(),
        READY => "Done. Click to get the reward".into(),
        _ if ui.early(quest) => format!("After: {}", parent(quest).map_or("", |p| QUESTS[p].title)),
        _ => ui.next_step(quest).map_or(String::new(), |step| format!("Next: {}", step.does)),
    }
}

/// What to do now, always at the top. A click opens it.
fn goal_card(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>, goal: usize) {
    let r = [pen.x - 3.0, pen.y, pen.w + 6.0, 28.0];
    let over = pen.hover(r);
    pen.draw.fill(r, if over { AQUA } else { 0xff3f_7f92 });
    pen.draw.fill([r[0] + 1.0, r[1] + 1.0, r[2] - 2.0, r[3] - 2.0], 0xff1b_2633);
    pen.icon(host, QUESTS[goal].item, [r[0] + 5.0, r[1] + 6.0], 16.0);
    let step = ui.next_step(goal).map_or("", |s| s.does);
    let wide = r[2] - 28.0;
    pen.draw.text(&pen.fit(QUESTS[goal].title, wide), [r[0] + 25.0, r[1] + 5.0], YELLOW, true);
    pen.draw.text(&pen.fit(step, wide), [r[0] + 25.0, r[1] + 15.0], WHITE, true);
    if over {
        pen.tooltip = vec![format!("Your goal: {}", QUESTS[goal].title), step.into()];
    }
    pen.hit(r, Click::Quest(goal));
    pen.y += 32.0;
}

/// The window over the page: a quest, or an item opened from it.
fn popup(host: &dyn ClientHost, ui: &mut Ui, draw: &mut dyn DrawContext, mouse: [f32; 2], tooltip: &mut Vec<String>) {
    const HEAD: f32 = 20.0;
    let [cx, _, cw, ch] = ui.canvas();
    let w = (cw - 2.0 * GAP).min(330.0);
    let h = (ui.tall + HEAD + 2.0 * GAP).clamp(90.0, ch - 2.0 * GAP);
    let [x, y] = [(cx + (cw - w) / 2.0).floor(), ((ch - h) / 2.0).floor()];
    ui.hits.push(([x, y, w, h], Click::Nothing));
    draw.fill([x - 1.0, y - 1.0, w + 2.0, h + 2.0], EDGE);
    draw.fill([x, y, w, h], 0xff33_3843);
    draw.fill([x, y, w, HEAD], PANEL);
    draw.fill([x, y + HEAD - 1.0, w, 1.0], EDGE);
    let id = ui.items.last().cloned();
    let (item, title) = match (&id, ui.quest) {
        (Some(id), _) => (id.clone(), key(host, id).map(|i| name(host, i)).unwrap_or_default()),
        (None, Some(q)) => (QUESTS[q].item.into(), QUESTS[q].title.into()),
        _ => return,
    };
    let mut head = Pen { draw: &mut *draw, x, y, w, view: [x, y, w, HEAD], mouse, hits: Vec::new(), tooltip: Vec::new() };
    head.icon(host, &item, [x + 5.0, y + 2.0], 16.0);
    let title = head.fit(&title, w - 60.0);
    let middle = x + (w - head.draw.text_width(&title)) / 2.0;
    head.draw.text(&title, [middle, y + 6.0], YELLOW, true);
    let r = [x + w - HEAD, y, HEAD, HEAD - 1.0];
    let color = if head.hover(r) { WHITE } else { 0xffff_7070 };
    head.draw.text("✕", [r[0] + 6.0, r[1] + 6.0], color, true);
    head.hit(r, Click::Close);
    ui.hits.append(&mut head.hits);

    let view = [x, y + HEAD, w, h - HEAD - 1.0];
    if draw.push_clip(view).is_err() {
        return;
    }
    let top = y + HEAD + GAP - ui.scroll[WINDOW];
    let mut pen = Pen { draw: &mut *draw, x: x + GAP, y: top, w: w - 2.0 * GAP, view, mouse, hits: Vec::new(), tooltip: Vec::new() };
    match (id, ui.quest) {
        (Some(id), _) => item_page(host, ui, &mut pen, &id),
        (None, Some(q)) => quest_page(host, ui, &mut pen, q),
        _ => {}
    }
    ui.tall = pen.y - top;
    ui.reach[WINDOW] = (ui.tall + 2.0 * GAP + HEAD - h).max(0.0);
    ui.scroll[WINDOW] = ui.scroll[WINDOW].min(ui.reach[WINDOW]);
    ui.hits.append(&mut pen.hits);
    tooltip.append(&mut pen.tooltip);
    let _ = draw.pop_clip();
    if ui.reach[WINDOW] > 0.0 {
        let long = view[3] * view[3] / (view[3] + ui.reach[WINDOW]);
        let at = view[1] + (view[3] - long) * ui.scroll[WINDOW] / ui.reach[WINDOW];
        draw.fill([x + w - 3.0, at, 2.0, long], 0xff8a_90a0);
    }
}

/// Slots side by side, as many rows as they need. Returns the height.
fn slots(host: &dyn ClientHost, pen: &mut Pen<'_>, [x, y]: [f32; 2], wide: f32, items: &[(&str, u32, bool)]) -> f32 {
    let columns = (wide / 20.0).floor().max(1.0) as usize;
    for (n, (item, count, had)) in items.iter().enumerate() {
        let at = [x + (n % columns) as f32 * 20.0, y + (n / columns) as f32 * 20.0];
        if let Some(item) = key(host, item) {
            pen.slot(host, item, at, *count);
        }
        if *had {
            pen.draw.text("✔", [at[0] + 10.0, at[1] + 9.0], GREEN, true);
        }
    }
    items.len().div_ceil(columns) as f32 * 20.0
}

fn quest_page(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>, index: usize) {
    let quest = &QUESTS[index];
    let first = first_step(index);
    let had = |n: usize| ui.steps.get(first + n) == Some(&1);
    let count = (0..quest.steps.len()).filter(|n| had(*n)).count();
    let half = (pen.w - GAP) / 2.0;
    let [left, right, top] = [pen.x, pen.x + half + GAP, pen.y];
    pen.draw.text(&format!("Tasks {count}/{}", quest.steps.len()), [left, top], 0xff8a_9cff, true);
    pen.draw.text(if quest.choose { "Rewards, choose one" } else { "Rewards" }, [right, top], GOLD, true);
    let tasks: Vec<_> = quest.steps.iter().enumerate().map(|(n, s)| (s.item, 1, had(n))).collect();
    let gifts: Vec<_> = quest.reward.iter().map(|(item, n)| (*item, *n, false)).collect();
    let low = slots(host, pen, [left, top + 12.0], half, &tasks);
    let gift = slots(host, pen, [right, top + 12.0], half, &gifts);
    pen.draw.text(&format!("{} XP", quest.xp), [right, top + 14.0 + gift], GREEN, true);
    let coins = format!("{} {}", quest.coins, if quest.coins == 1 { "coin" } else { "coins" });
    pen.draw.text(&coins, [right + 50.0, top + 14.0 + gift], GOLD, true);
    let bottom = top + 12.0 + low.max(gift + 12.0);
    pen.draw.fill([right - GAP / 2.0, top, 1.0, bottom - top], EDGE);
    pen.y = bottom + 3.0;
    pen.draw.fill([pen.x, pen.y, pen.w, 1.0], EDGE);
    pen.y += 6.0;

    pen.text(quest.how, 0.0, WHITE);
    pen.y += 4.0;
    match ui.state(index) {
        CLAIMED => pen.line("✔ Done, reward claimed", 0.0, GREEN),
        READY if quest.choose => {
            pen.line("Choose your reward", 0.0, GOLD);
            pen.y += 2.0;
            for (n, (item, count)) in quest.reward.iter().enumerate() {
                let top = pen.y;
                pen.icon(host, item, [pen.x, top + 1.0], 16.0);
                let label = format!("{count} × {}", key(host, item).map(|i| name(host, i)).unwrap_or_default());
                pen.x += 21.0;
                pen.button(&label, Click::Ask(format!("{}.{n}", quest.id)));
                pen.x -= 21.0;
            }
        }
        READY => pen.button("Claim reward", Click::Ask(quest.id.into())),
        _ if ui.goal == Some(index) => pen.line("This is your goal", 0.0, AQUA),
        _ => pen.button("Make this my goal", Click::Ask(format!("@{}", quest.id))),
    }
    if let Some(before) = parent(index).filter(|_| ui.early(index)) {
        pen.link(host, before, "First: ");
    }
    pen.y += 4.0;
    let next = if ui.state(index) == 0 { ui.next_step(index) } else { None };
    pen.line(if quest.all { "What to do, in any order" } else { "What to do" }, 0.0, YELLOW);
    pen.y += 2.0;
    for (n, step) in quest.steps.iter().enumerate() {
        let top = pen.y;
        let row = [pen.x, top, pen.w, LINE];
        let is_next = next.is_some_and(|s| std::ptr::eq(s, step));
        let color = if pen.hover(row) {
            AQUA
        } else if had(n) {
            GREEN
        } else if is_next {
            YELLOW
        } else {
            WHITE
        };
        pen.hit(row, Click::Item(step.item.into()));
        pen.line(if had(n) { "✔" } else if is_next { "▶" } else { "•" }, 0.0, color);
        pen.y = top;
        pen.text(step.does, 11.0, color);
        if !step.tip.is_empty() {
            pen.text(step.tip, 11.0, GRAY);
        }
        pen.y += 3.0;
    }
    if !quest.learn.is_empty() {
        pen.y += 3.0;
        pen.line("How it works", 0.0, YELLOW);
        pen.y += 2.0;
    }
    for fact in quest.learn {
        let top = pen.y;
        pen.line("•", 0.0, GRAY);
        pen.y = top;
        pen.text(fact, 11.0, WHITE);
        pen.y += 3.0;
    }
    let after: Vec<usize> = (0..QUESTS.len()).filter(|q| QUESTS[*q].parent == quest.id).collect();
    if !after.is_empty() {
        pen.y += 3.0;
        pen.line("Goes on with", 0.0, YELLOW);
        pen.y += 2.0;
    }
    for q in after {
        pen.link(host, q, "");
    }
}

fn item_page(host: &dyn ClientHost, ui: &mut Ui, pen: &mut Pen<'_>, id: &str) {
    if ui.quest.is_some() {
        pen.button("‹ Back", Click::Back);
    }
    let source = SOURCES.iter().find(|(of, _)| *of == id).map(|(_, text)| *text);
    let steps = || QUESTS.iter().flat_map(|q| q.steps);
    let tip = steps().find(|s| s.item == id && !s.tip.is_empty()).map(|s| s.tip);
    for text in [source, tip].into_iter().flatten() {
        pen.text(text, 0.0, GRAY);
        pen.y += 3.0;
    }
    // The step before a tree's drop is its sapling.
    let sapling = steps().zip(steps().skip(1)).find(|(a, b)| b.item == id && a.item.ends_with("_sapling"));
    if let Some(tree) = sapling.and_then(|(a, _)| key(host, a.item)) {
        let top = pen.y;
        pen.slot(host, tree, [pen.x, top], 1);
        pen.y += 5.0;
        pen.line("It grows on this tree", 23.0, WHITE);
        pen.y = top + 22.0;
    }
    let shown = ui.recipes.get_or_insert_with(|| {
        if let Some((_, cached)) = ui.recipe_cache.iter().find(|(k, _)| k == id) {
            return cached.clone();
        }
        let found = recipes(host, id);
        if ui.recipe_cache.len() >= 64 {
            ui.recipe_cache.remove(0);
        }
        ui.recipe_cache.push((id.to_owned(), found.clone()));
        found
    });
    if shown.is_empty() && source.is_none() && tip.is_none() {
        pen.text("No recipe here. JEI may know more: point at the item in your inventory and press R.", 0.0, GRAY);
    }
    let turn = (host.millis() / 1000) as usize;
    for recipe in shown.iter() {
        pen.y += 2.0;
        pen.text(&recipe.label, 0.0, WHITE);
        pen.y += 2.0;
        let [x, y] = [pen.x, pen.y];
        let rows = recipe.cells.len().div_ceil(3).max(1);
        for (n, cell) in recipe.cells.iter().enumerate() {
            let at = [x + (n % 3) as f32 * 18.0, y + (n / 3) as f32 * 18.0];
            if cell.is_empty() {
                pen.draw.fill([at[0], at[1], 18.0, 18.0], 0xff37_3737);
                pen.draw.fill([at[0] + 1.0, at[1] + 1.0, 17.0, 17.0], 0xff6b_6b6b);
            } else {
                pen.slot(host, cell[turn % cell.len()], at, 1);
            }
        }
        let middle = y + rows as f32 * 9.0 - 9.0;
        let after = x + recipe.cells.len().min(3) as f32 * 18.0;
        pen.draw.text("→", [after + 8.0, middle + 5.0], WHITE, true);
        pen.slot(host, recipe.result, [after + 24.0, middle], recipe.count);
        pen.y = y + rows as f32 * 18.0 + 6.0;
    }
}

/// Recipe types whose files name their inputs, and sometimes a chemical, outside a grid.
const MACHINES: [(&str, &str); 10] = [
    ("minecraft:smelting", "Smelt in a furnace"),
    ("minecraft:stonecutting", "Cut in a stonecutter"),
    ("mekanism:metallurgic_infusing", "Metallurgic Infuser"),
    ("mekanism:enriching", "Enrichment Chamber"),
    ("mekanism:crushing", "Crusher"),
    ("ae2:transform", "Drop into water together"),
    ("farmersdelight:cooking", "Cooking Pot"),
    ("farmersdelight:cutting", "Cut on a Cutting Board with a knife"),
    ("powah:energizing", "Energizing Orb"),
    ("mekanism:compressing", "Osmium Compressor"),
];
/// Enough for every Data Model.
const MOST: usize = 14;

/// How to make `id`, from the recipes that the client knows: the game's, the mods' and this pack's.
fn recipes(host: &dyn ClientHost, id: &str) -> Vec<Shown> {
    let fits = |ingredient: &str| -> Vec<ItemKey> {
        let found = host.recipe_ingredient(ingredient).ok().flatten();
        found.and_then(|i| i.item_keys(host).ok()).map(|keys| keys.to_vec()).unwrap_or_default()
    };
    let mut shown = Vec::new();
    let Some(result) = key(host, id) else {
        return shown;
    };
    for recipe in host.recipes_of_type("minecraft:crafting").iter() {
        let made = recipe.json.get("result");
        if made.and_then(|r| r.get("id")).and_then(|i| i.as_str()) != Some(id) {
            continue;
        }
        let count = made.and_then(|r| r.get("count")).and_then(|c| c.as_u64()).unwrap_or(1) as u32;
        let mut cells = Vec::new();
        let pattern = recipe.json.get("pattern").and_then(|p| p.as_array());
        if let (Some(rows), Some(keys)) = (pattern, recipe.json.get("key")) {
            for row in rows.iter().filter_map(|r| r.as_str()) {
                for c in row.chars().chain("   ".chars()).take(3) {
                    cells.push(keys.get(c.to_string()).map(|i| fits(&i.to_string())).unwrap_or_default());
                }
            }
        } else if let Some(list) = recipe.json.get("ingredients").and_then(|i| i.as_array()) {
            cells = list.iter().map(|i| fits(&i.to_string())).collect();
        }
        cells.resize(9, Vec::new());
        let named = made.and_then(|r| r.get("components")?.get("minecraft:item_name")?.as_str());
        let label = named.map_or("Craft".into(), |name| format!("Craft {name}"));
        shown.push(Shown { label, cells, result, count });
    }
    for (kind, label) in MACHINES {
        for recipe in host.recipes_of_type(kind).iter() {
            let json = &recipe.json;
            let made = json.get("result").or_else(|| json.get("output"));
            let made = made.and_then(|r| r.as_array().and_then(|list| list.first()).or(Some(r)));
            if made.and_then(|r| r.get("id")).and_then(|i| i.as_str()) != Some(id) {
                continue;
            }
            let count = made.and_then(|r| r.get("count")).and_then(|c| c.as_u64()).unwrap_or(1) as u32;
            let cells: Vec<_> = if let Some(list) = json.get("ingredients").and_then(|i| i.as_array()) {
                list.iter().map(|i| fits(&i.to_string())).collect()
            } else {
                let input = json.get("item_input").or_else(|| json.get("input"));
                let one = input.and_then(|i| i.get("ingredient")).or_else(|| json.get("ingredient"));
                one.map(|i| fits(&i.to_string())).into_iter().collect()
            };
            let chemical = json.get("chemical_input").and_then(|c| {
                let amount = c.get("amount")?.as_u64()?;
                let of = c.get("ingredient")?.as_str()?.rsplit(':').next()?.to_string();
                Some(format!("{label} with {amount} {of}"))
            });
            if cells.iter().all(|c| !c.is_empty()) {
                shown.push(Shown { label: chemical.unwrap_or_else(|| label.into()), cells, result, count });
            }
        }
    }
    // Packing and unpacking blocks says little about where an item comes from.
    shown.sort_by_key(|r| r.count == 9 || r.cells.iter().all(|c| !c.is_empty() && *c == r.cells[0]) && r.cells.len() == 9);
    shown.truncate(MOST);
    shown
}
