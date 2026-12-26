//! The Quest Map: one screen for the quests, their steps, recipes and rewards. It opens in place of the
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
    reward: &'static str,
    learn: &'static [&'static str],
    steps: &'static [Step],
}
include!("quests.generated.rs");

const ID: &str = "sky_trees";
const READY: u8 = 1;
const CLAIMED: u8 = 2;

/// What the player clicked: empty to look, a quest id to claim, `*` for all, `@id` for a goal, `-` for the bar.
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
    goal: i32,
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
        send(host, player, false);
        Ok(())
    });
    let state = view.play_to_client_typed::<State>(PayloadId("sky_trees:quests".into()), |state, _| {
        let mut ui = UI.lock().unwrap();
        if state.open {
            ui.wanted = OPEN_TRIES;
        }
        ui.goal = usize::try_from(state.goal - 1).ok();
        ui.bar = state.bar;
        ui.quests = state.quests;
        ui.steps = state.steps;
        if std::mem::take(&mut ui.stale) || ui.quest.is_none() {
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
            } else if let Some(q) = quest(ask) {
                run(host, player, &format!("claim/{}", q.id));
            }
        }
    }
}

pub fn send(host: &mut dyn ServerHost, player: PlayerRef, open: bool) {
    run(host, player, "find");
    let Some(name) = player.profile(&*host).map(|p| p.name) else {
        return;
    };
    let goal = host.scoreboard_score("#goal", "sq.calc").unwrap_or(0);
    let bar = host.scoreboard_score(&name, "sq.bar") != Some(1);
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
        let _ = wire.send(host, player, &State { open, bar, goal, quests, steps });
    }
}

// ------------------------------------------------------------- client --

/// A dialog or the chat may still be closing when the server's answer arrives.
const OPEN_TRIES: u32 = 40;
const GAP: f32 = 8.0;
const NODE: f32 = 22.0;
const PITCH: f32 = 28.0;
const LINE: f32 = 10.0;
const WHITE: u32 = 0xffff_ffff;
const GRAY: u32 = 0xffa8_a8a8;
const YELLOW: u32 = 0xffff_dd55;
const GREEN: u32 = 0xff6b_e36b;
const AQUA: u32 = 0xff6f_e0ff;

#[derive(Clone, PartialEq)]
enum Click {
    Quest(usize),
    Chapter(usize),
    Item(String),
    Back,
    Ask(String),
}
/// A recipe as the page draws it. A cell holds every item that fits.
struct Shown {
    label: String,
    cells: Vec<Vec<ItemKey>>,
    result: ItemKey,
    count: u32,
}
struct Ui {
    wanted: u32,
    /// Just opened: what is shown is older than the next answer.
    stale: bool,
    close: bool,
    bar: bool,
    /// The chapters whose quests are hidden.
    folded: [bool; CHAPTERS.len()],
    goal: Option<usize>,
    quests: Vec<u8>,
    steps: Vec<u8>,
    quest: Option<usize>,
    /// The items opened from the quest, the last one on top.
    items: Vec<String>,
    recipes: Option<Vec<Shown>>,
    asks: Vec<String>,
    scroll: [f32; 2],
    /// How far each side can scroll, measured while drawing.
    reach: [f32; 2],
    split: f32,
    hits: Vec<([f32; 4], Click)>,
}
impl Ui {
    /// Shows the goal, from the top. A chapter is folded when it is finished, or when nothing of it can be started yet.
    fn restart(&mut self) {
        for (c, folded) in self.folded.iter_mut().enumerate() {
            let quests = || (0..QUESTS.len()).filter(|q| QUESTS[*q].chapter == c);
            let state = |q: usize| self.quests.get(q).copied().unwrap_or(0);
            let open = |q: usize| state(q) == READY || state(q) == 0 && parent(q).is_none_or(|p| state(p) > 0);
            *folded = !quests().any(open);
        }
        self.quest = self.goal;
        self.items.clear();
        self.recipes = None;
        self.scroll = [0.0; 2];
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
}
fn parent(quest: usize) -> Option<usize> {
    QUESTS.iter().position(|q| q.id == QUESTS[quest].parent)
}
/// Where the quest's steps begin in [`State::steps`].
fn first_step(quest: usize) -> usize {
    QUESTS[..quest].iter().map(|q| q.steps.len()).sum()
}
static UI: Mutex<Ui> = Mutex::new(Ui {
    wanted: 0,
    stale: false,
    close: false,
    bar: true,
    folded: [false; CHAPTERS.len()],
    goal: None,
    quests: Vec::new(),
    steps: Vec::new(),
    quest: None,
    items: Vec::new(),
    recipes: None,
    asks: Vec::new(),
    scroll: [0.0; 2],
    reach: [0.0; 2],
    split: 0.0,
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

pub fn scroll(mouse: [f32; 2], by: f32) {
    let mut ui = UI.lock().unwrap();
    let side = usize::from(mouse[0] > ui.split);
    ui.scroll[side] = (ui.scroll[side] - by * 20.0).clamp(0.0, ui.reach[side]);
}

pub fn click(host: &dyn ClientHost, mouse: [f32; 2]) {
    let mut ui = UI.lock().unwrap();
    let hit = ui.hits.iter().rev().find(|(r, _)| inside(*r, mouse));
    let Some(click) = hit.map(|(_, c)| c.clone()) else {
        return;
    };
    let _ = host.play_local_sound(&SoundPlay::ui("minecraft:ui.button.click"), 0);
    match click {
        Click::Quest(q) => {
            ui.quest = Some(q);
            ui.items.clear();
        }
        Click::Chapter(c) => {
            ui.folded[c] = !ui.folded[c];
            return;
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
        Click::Ask(what) => {
            ui.asks.push(what);
            return;
        }
    }
    ui.recipes = None;
    ui.scroll[1] = 0.0;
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

impl Pen<'_> {
    /// A row that opens another quest.
    fn link(&mut self, host: &dyn ClientHost, quest: usize, before: &str) {
        let r = [self.x, self.y, self.w, 18.0];
        if self.visible(r) {
            let color = if self.hover(r) { AQUA } else { WHITE };
            if let Some(item) = key(host, QUESTS[quest].item) {
                self.draw.item(item, [r[0], r[1]], 16.0);
            }
            let extra = if QUESTS[quest].side { "  (optional)" } else { "" };
            self.draw.text(&format!("{before}{}{extra}", QUESTS[quest].title), [r[0] + 21.0, r[1] + 4.0], color, true);
            self.hit(r, Click::Quest(quest));
        }
        self.y += 19.0;
    }
}

/// Draws one side of the screen from the top down and collects what can be clicked.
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
    fn hit(&mut self, r: [f32; 4], click: Click) {
        if self.visible(r) {
            self.hits.push((r, click));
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
        if count > 1 {
            let n = count.to_string();
            let x = at[0] + 18.0 - self.draw.text_width(&n);
            self.draw.text(&n, [x, at[1] + 10.0], WHITE, true);
        }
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
        let r = [self.x, self.y, self.w - GAP, 11.0];
        if self.visible(r) {
            let color = if self.hover(r) { AQUA } else { WHITE };
            self.draw.fill([r[0], r[1], 9.0, 9.0], color);
            self.draw.fill([r[0] + 1.0, r[1] + 1.0, 7.0, 7.0], 0xff1b_2633);
            if on {
                self.draw.fill([r[0] + 2.0, r[1] + 2.0, 5.0, 5.0], GREEN);
            }
            self.draw.text(&format!("{label}: {}", if on { "on" } else { "off" }), [r[0] + 14.0, r[1]], color, true);
            self.hit(r, click);
        }
        self.y += 16.0;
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
}

pub fn render(host: &dyn ClientHost, draw: &mut dyn DrawContext, mouse: [f32; 2]) {
    let mut ui = UI.lock().unwrap();
    let ui = &mut *ui;
    let [w, h] = draw.size();
    draw.fill([0.0, 0.0, w, h], 0xf610_141c);
    let columns = ((w * 0.5 - 2.0 * GAP) / PITCH).floor().clamp(4.0, 8.0);
    ui.split = GAP + columns * PITCH + GAP;
    draw.fill([ui.split, 0.0, 1.0, h], 0xff3a_4250);
    ui.hits.clear();
    let mut tooltip = Vec::new();
    for side in 0..2 {
        let x = if side == 0 { GAP } else { ui.split + GAP };
        let wide = if side == 0 { ui.split - GAP } else { w - x - GAP };
        let view = [x - 2.0, 0.0, wide + 4.0, h];
        if draw.push_clip(view).is_err() {
            continue;
        }
        let top = GAP - ui.scroll[side];
        let mut pen = Pen { draw: &mut *draw, x, y: top, w: wide, view, mouse, hits: Vec::new(), tooltip: Vec::new() };
        if side == 0 {
            chapters(host, ui, &mut pen, columns as usize);
        } else if let Some(id) = ui.items.last().cloned() {
            item_page(host, ui, &mut pen, &id);
        } else if let Some(quest) = ui.quest {
            quest_page(host, ui, &mut pen, quest);
        } else {
            pen.text("You finished every quest. Well done!", 0.0, GREEN);
        }
        ui.reach[side] = (pen.y - top + 2.0 * GAP - h).max(0.0);
        ui.hits.append(&mut pen.hits);
        tooltip.append(&mut pen.tooltip);
        let _ = draw.pop_clip();
        ui.scroll[side] = ui.scroll[side].min(ui.reach[side]);
    }
    if !tooltip.is_empty() {
        let lines: Vec<Text> = tooltip.iter().map(|line| Text::literal(line)).collect();
        let _ = draw.gui_tooltip(&lines, mouse);
    }
}

/// The map: the quests of each chapter in rows.
fn chapters(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>, columns: usize) {
    let done = ui.quests.iter().filter(|s| **s > 0).count();
    pen.line(&format!("Quest Map   {done} of {} done", QUESTS.len()), 0.0, YELLOW);
    pen.draw.fill([pen.x, pen.y, pen.w - GAP, 3.0], 0xff2a_303c);
    pen.draw.fill([pen.x, pen.y, (pen.w - GAP) * done as f32 / QUESTS.len() as f32, 3.0], GREEN);
    pen.y += 8.0;
    if let Some(goal) = ui.goal {
        goal_card(host, ui, pen, goal);
    }
    pen.tick("Show the goal while playing", ui.bar, Click::Ask("-".into()));
    if ui.quests.contains(&READY) {
        pen.button("Claim all rewards", Click::Ask("*".into()));
    }
    for (c, (title, side)) in CHAPTERS.iter().enumerate() {
        let quests: Vec<usize> = (0..QUESTS.len()).filter(|q| QUESTS[*q].chapter == c).collect();
        let done = quests.iter().filter(|q| ui.state(**q) > 0).count();
        let row = [pen.x, pen.y - 2.0, pen.w - GAP, LINE + 2.0];
        let color = if pen.hover(row) {
            AQUA
        } else if done == quests.len() {
            GREEN
        } else {
            WHITE
        };
        let (sign, extra) = (if ui.folded[c] { "+" } else { "-" }, if *side { "  (optional)" } else { "" });
        pen.hit(row, Click::Chapter(c));
        pen.line(&format!("{sign} {title}  {done}/{}{extra}", quests.len()), 0.0, color);
        pen.y += 1.0;
        if ui.folded[c] {
            pen.y += 3.0;
            continue;
        }
        let top = pen.y;
        for (n, &q) in quests.iter().enumerate() {
            let at = [pen.x + (n % columns) as f32 * PITCH, top + (n / columns) as f32 * PITCH];
            let r = [at[0], at[1], NODE, NODE];
            if n % columns > 0 {
                pen.draw.fill([at[0] - PITCH + NODE, at[1] + 10.0, PITCH - NODE, 2.0], 0xff5a_6474);
            }
            let color = match ui.state(q) {
                CLAIMED => 0xff9a_7420,
                READY => 0xff2f_a846,
                _ => 0xff3b_4352,
            };
            let border = if ui.quest == Some(q) {
                WHITE
            } else if ui.goal == Some(q) {
                AQUA
            } else {
                0xff11_141a
            };
            pen.draw.fill(r, border);
            pen.draw.fill([r[0] + 1.0, r[1] + 1.0, NODE - 2.0, NODE - 2.0], color);
            if let Some(item) = key(host, QUESTS[q].item) {
                pen.draw.item(item, [r[0] + 3.0, r[1] + 3.0], 16.0);
            }
            if ui.early(q) {
                pen.draw.fill([r[0] + 1.0, r[1] + 1.0, NODE - 2.0, NODE - 2.0], 0x9010_141c);
            }
            if pen.hover(r) {
                pen.tooltip = vec![QUESTS[q].title.into(), about(ui, q)];
            }
            pen.hit(r, Click::Quest(q));
        }
        pen.y = top + quests.len().div_ceil(columns) as f32 * PITCH + 3.0;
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
    let r = [pen.x, pen.y, pen.w - GAP, 30.0];
    let over = pen.hover(r);
    pen.draw.fill(r, if over { AQUA } else { 0xff3f_7f92 });
    pen.draw.fill([r[0] + 1.0, r[1] + 1.0, r[2] - 2.0, r[3] - 2.0], 0xff1b_2633);
    if let Some(item) = key(host, QUESTS[goal].item) {
        pen.draw.item(item, [r[0] + 6.0, r[1] + 7.0], 16.0);
    }
    let step = ui.next_step(goal).map_or("", |s| s.does);
    pen.draw.text(&format!("Now: {}", QUESTS[goal].title), [r[0] + 28.0, r[1] + 5.0], YELLOW, true);
    pen.draw.text(&pen.fit(step, r[2] - 32.0), [r[0] + 28.0, r[1] + 16.0], WHITE, true);
    if over {
        pen.tooltip = vec![step.into()];
    }
    pen.hit(r, Click::Quest(goal));
    pen.y += 35.0;
}

fn heading(host: &dyn ClientHost, pen: &mut Pen<'_>, item: &str, title: &str) {
    if let Some(item) = key(host, item) {
        pen.draw.item(item, [pen.x, pen.y], 16.0);
    }
    pen.y += 4.0;
    pen.line(title, 22.0, YELLOW);
    pen.y += 6.0;
}

fn quest_page(host: &dyn ClientHost, ui: &Ui, pen: &mut Pen<'_>, index: usize) {
    let quest = &QUESTS[index];
    heading(host, pen, quest.item, quest.title);
    pen.text(quest.how, 0.0, GRAY);
    pen.text(&format!("Reward: {}", quest.reward), 0.0, 0xffff_c040);
    pen.y += 4.0;
    match ui.state(index) {
        CLAIMED => pen.line("✔ Done, reward claimed", 0.0, GREEN),
        READY => pen.button("Claim reward", Click::Ask(quest.id.into())),
        _ if ui.goal == Some(index) => pen.line("This is your goal", 0.0, AQUA),
        _ => pen.button("Make this my goal", Click::Ask(format!("@{}", quest.id))),
    }
    if let Some(before) = parent(index).filter(|_| ui.early(index)) {
        pen.link(host, before, "First: ");
    }
    pen.y += 4.0;
    let first = first_step(index);
    let next = if ui.state(index) == 0 { ui.next_step(index) } else { None };
    let had = (0..quest.steps.len()).filter(|n| ui.steps.get(first + n) == Some(&1)).count();
    let which = if quest.all { "Do all of them, in any order" } else { "Click a step for its recipe" };
    pen.line(&format!("Steps {had}/{}   {which}", quest.steps.len()), 0.0, GRAY);
    pen.y += 3.0;
    for (n, step) in quest.steps.iter().enumerate() {
        let top = pen.y;
        let had = ui.steps.get(first + n) == Some(&1);
        let row = [pen.x, top, pen.w, 20.0];
        if next.is_some_and(|s| std::ptr::eq(s, step)) {
            pen.draw.fill([pen.x - 2.0, top - 1.0, pen.w, 21.0], 0xff24_3a46);
        }
        pen.hit(row, Click::Item(step.item.into()));
        if let Some(item) = key(host, step.item) {
            pen.slot(host, item, [pen.x, top], 1);
        }
        let color = if had {
            GREEN
        } else if pen.hover(row) {
            AQUA
        } else {
            WHITE
        };
        pen.text(&format!("{}{}", if had { "✔ " } else { "" }, step.does), 23.0, color);
        if !step.tip.is_empty() {
            pen.text(step.tip, 23.0, GRAY);
        }
        pen.y = pen.y.max(top + 19.0) + 3.0;
    }
    if !quest.learn.is_empty() {
        pen.y += 4.0;
        pen.line("How it works", 0.0, YELLOW);
        pen.y += 2.0;
    }
    for fact in quest.learn {
        let top = pen.y;
        pen.line("•", 0.0, GRAY);
        pen.y = top;
        pen.text(fact, 8.0, WHITE);
        pen.y += 3.0;
    }
    let after: Vec<usize> = (0..QUESTS.len()).filter(|q| QUESTS[*q].parent == quest.id).collect();
    if !after.is_empty() {
        pen.y += 4.0;
        pen.line("Goes on with", 0.0, YELLOW);
        pen.y += 2.0;
    }
    for q in after {
        pen.link(host, q, "");
    }
}

fn item_page(host: &dyn ClientHost, ui: &mut Ui, pen: &mut Pen<'_>, id: &str) {
    pen.button("‹ Back", Click::Back);
    let Some(item) = key(host, id) else {
        return;
    };
    heading(host, pen, id, &name(host, item));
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
    let shown = ui.recipes.get_or_insert_with(|| recipes(host, id));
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
const MACHINES: [(&str, &str); 6] = [
    ("minecraft:smelting", "Smelt in a furnace"),
    ("minecraft:stonecutting", "Cut in a stonecutter"),
    ("mekanism:metallurgic_infusing", "Metallurgic Infuser"),
    ("mekanism:enriching", "Enrichment Chamber"),
    ("mekanism:crushing", "Crusher"),
    ("ae2:transform", "Drop into water together"),
];
const MOST: usize = 4;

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
        shown.push(Shown { label: "Craft".into(), cells, result, count });
    }
    for (kind, label) in MACHINES {
        for recipe in host.recipes_of_type(kind).iter() {
            let json = &recipe.json;
            let made = json.get("result").or_else(|| json.get("output"));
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
