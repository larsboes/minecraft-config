"""Adapt pinned registry sources in a private build directory. Never patch the registry."""

import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
import tomllib
import zipfile
from pathlib import Path

HERE = Path(__file__).parent
EXTRA_SLOTS = 9 + 12  # Controls and crafting slots in ingredients.rs.
# Slots: columns on screen, upgrade slots.
TIERS = {
    27: (9, 1),
    45: (15, 1),
    54: (14, 2),
    81: (14, 3),
    108: (16, 5),
    120: (15, 7),
}


def tiers(core):
    """The next tier of each upgrade and its cost, from the recipes that keep the upgrade's settings."""
    found = {}
    files = [
        *sorted(core.glob("data/sophisticated*/recipe/*.json")),
        *sorted((HERE.parent / "pack/data/sky_trees/recipe").glob("*.json")),
    ]
    for file in files:
        recipe = json.loads(file.read_text())
        if "copy" not in recipe:
            continue
        to = recipe["result"]["id"]
        key = {
            letter: [item] if isinstance(item, str) else item
            for letter, item in recipe["key"].items()
        }
        letters = (
            "".join(recipe["pattern"]).replace(" ", "").replace(recipe["copy"], "")
        )
        cost = {
            key[letter][0]: letters.count(letter) for letter in sorted(set(letters))
        }
        for source in key[recipe["copy"]]:
            # Other recipes turn an upgrade into a different kind.
            better = to == source.replace(":", ":advanced_")
            if (better or to.startswith("sky_trees:")) and not any(
                "#" in i for i in cost
            ):
                found[source] = (to, cost)
    rows = [
        f'    ("{source}", Tier {{ to: "{to}", cost: &['
        + ", ".join(f'("{item}", {count})' for item, count in cost.items())
        + "] }),"
        for source, (to, cost) in sorted(found.items())
    ]
    return "\n".join(
        [
            "//! Written by compat/prepare.py from the recipes: what each upgrade can become.",
            "pub struct Tier {",
            "    pub to: &'static str,",
            "    pub cost: &'static [(&'static str, u32)],",
            "}",
            "",
            "pub fn tier(id: &str) -> Option<&'static Tier> {",
            "    TIERS.iter().find(|(from, _)| *from == id).map(|(_, tier)| tier)",
            "}",
            "",
            f"static TIERS: [(&str, Tier); {len(rows)}] = [",
            *rows,
            "];",
            "",
        ]
    )


def patch(path, digest, edits, cuts=()):
    """Apply each edit once. A cut drops everything from its first text up to its second."""
    if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        raise SystemExit(
            f"Review the changed {path.parent.parent.name}/{path.name} before building."
        )
    text = path.read_text()
    for before, after in edits:
        if text.count(before) != 1:
            raise SystemExit(f"Expected one occurrence of {before!r} in {path.name}.")
        text = text.replace(before, after)
    for start, end in cuts:
        if text.count(start) != 1 or text.count(end) != 1:
            raise SystemExit(f"Expected one {start!r} and one {end!r} in {path.name}.")
        text = text[: text.index(start)] + text[text.index(end) :]
    path.write_text(text)


def jei(root):
    src = root / "src"
    # Every lookup needs our pages, so each of the three ways to one builds them first.
    extra = (
        "if !self.extra(&mut clk, reg) {{\n            return {};\n        }}\n        "
    )
    quoted = 'let quoted = format!("{id:?}");'
    whole = "let done = if let Some(stage) = RECIPE_STAGES"
    by_id = """if let Some(stage) = RECIPE_STAGES.iter().position(|s| *s == uid) {
            let list"""
    patch(
        src / "index.rs",
        "d2218f85fc73a65f62aefc8d7a0e0fadcfe1768a4f9f0390f8206798afe814f7",
        [
            (
                "struct Builder<'a> {",
                '#[path = "skyblock.rs"]\npub(crate) mod skyblock;\nstruct Builder<\'a> {',
            ),
            ("if names {", "if names || (stage == 0 && skyblock::hidden(r)) {"),
            (
                "let examples = special_examples(b, cat, r, src);",
                """if skyblock::hidden(r) {
                return skyblock::display(b, cat, r).into_iter().collect();
            }
            let examples = special_examples(b, cat, r, src);""",
            ),
            (
                "    tag_pages: HashSet<String>,\n}",
                """    tag_pages: HashSet<String>,
    /// Pages of skyblock.rs that are still to build. None before the first lookup.
    extra: Option<std::collections::VecDeque<skyblock::Job>>,
}""",
            ),
            (quoted, extra.format("false") + quoted),
            (whole, extra.format("false") + whole),
            (by_id, extra.format("None") + by_id),
            (
                "    fn rule_texts(&mut self",
                """    fn extra(&mut self, clk: &mut Clock<'_>, reg: &Registry) -> bool {
        let mut left = self.lazy.extra.take().unwrap_or_else(|| skyblock::jobs(clk.host));
        while clk.more()
            && let Some(job) = left.pop_front()
        {
            let mut b = Builder { host: clk.host, keys: std::mem::take(&mut self.lazy.keys) };
            let recs = skyblock::run(&mut b, reg, job, &mut left);
            self.lazy.keys = b.keys;
            for rec in recs {
                push_rec(self, rec);
            }
            clk.did();
        }
        let done = left.is_empty();
        self.lazy.extra = Some(left);
        done
    }

    fn rule_texts(&mut self""",
            ),
        ],
    )
    shutil.copyfile(HERE / "jei.rs", src / "skyblock.rs")
    patch(
        src / "lib.rs",
        "91ea461d639ff3d92428e000be4001bd1797aff03df9b360491e174e57c81030",
        [
            (
                "registry: Registry::vanilla(),",
                "registry: index::skyblock::registry(),",
            ),
            (
                "Out::Transfer { recipe, max } => host.transfer_recipe_id(&recipe, max),",
                """Out::Transfer { recipe, max } => {
                let target = with_state(|s| s.target).flatten();
                match index::skyblock::fill(host, target, &recipe, max) {
                    Ok(true) => {}
                    Ok(false) => host.transfer_recipe_id(&recipe, max),
                    Err(why) => notice(host, why, &[], true),
                }
            }""",
            ),
            # The shortcut starts a new search. Alt+Up brings the old one back.
            (
                """        if is("focusSearch") && self.visible(host) {
""",
                """        // Command is the Mac's modifier for it.
        if is("focusSearch") || (name == "f" && modifiers & 15 == 8) {
            self.set_visible(host, true);
            search::remember(&mut self.history, &self.search);
            self.search.clear();
            self.history_pos = None;
""",
            ),
        ],
    )


def item_scroller(root):
    """Double chests share their menu with terminals and Sophisticated chests, which `rules` blocks.
    Only the game's own double chest has a translated title. A renamed one stays blocked."""
    # Horizon publishes no SDK for the build that the package names. Use the one of Sky Trees.
    patch(
        root / "Cargo.toml",
        "4baa871730606e8fa710b575efe0ca79c25cfcc32830648df9492c20e816ef37",
        [
            (
                "0a875da91dbb0fdcb7ba8c42c11341aa229af51a",
                "0342a42bd8279d6d5ba4b06ef6f3271b797f5667",
            )
        ],
    )
    patch(
        root / "src/lib.rs",
        "8db03c31466f01e36991cd7b2572d6d5400040fc2c1a2edd6d5fcd10297bf321",
        [
            (
                """        self.rules.menu_allowed(id)
    }
""",
                """        self.rules.menu_allowed(id) || double_chest(screen)
    }
""",
            ),
            (
                "impl State {",
                """fn double_chest(screen: &ScreenView<'_>) -> bool {
    screen.menu == Some("minecraft:generic_9x6")
        && screen.title.is_some_and(|title| matches!(&title.content,
            mod_api::text::TextContent::Translatable { key, .. } if key == "container.chestDouble"))
}

impl State {""",
            ),
        ],
    )


# Registry packages that the installer rebuilds: the package hash, the edit and what a skipped rebuild lacks.
REBUILDS = {
    "jei_horizon": (
        "588612bdddc31559874a7185d1e8307321382437adbe104dd18fa4c557dd306b",
        jei,
        "the added recipe pages",
    ),
    "item_scroller": (
        "997fbf4f3165ff218d791ff7f6fa9821e51d7aa98e668c2e54b28cb89908facb",
        item_scroller,
        "shortcuts in double chests",
    ),
}


def rebuild(home, mod):
    mod = str(mod)
    original, edit, lost = REBUILDS[mod]
    package = home / f"horizon-mods/{mod}.hmod"
    pins = tomllib.loads((HERE.parents[1] / "tools/mod-scan.toml").read_text())
    pins = [p for p in pins["reviewed"] if p["id"] == mod]
    reviewed = {p["sha256"] for p in pins}
    previous = {digest for p in pins for digest in p.get("previous", [])}
    digest = hashlib.sha256(package.read_bytes()).hexdigest()
    if digest in reviewed:
        return
    # The next review starts from the registry package again, so it is kept.
    saved = home / "config/skyblock/upstream" / package.name
    if digest == original:
        saved.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(package, saved)
    if (
        digest not in previous | {original}
        or not saved.is_file()
        or hashlib.sha256(saved.read_bytes()).hexdigest() != original
    ):
        raise SystemExit(f"Install the pinned {mod} registry package before building.")
    # Cargo includes the absolute SDK path in symbol names. See docs/releases.md.
    stage = Path(
        "/tmp/skyblock-jei" if mod == "jei_horizon" else f"/tmp/skyblock-{mod}"
    )
    try:
        stage.mkdir(mode=0o700)
    except FileExistsError:
        raise SystemExit(
            f"Build folder in use: {stage}. Check for an interrupted build."
        ) from None
    try:
        with zipfile.ZipFile(saved) as archive:
            archive.extractall(stage)
        edit(stage)
        subprocess.run(
            ["cargo", "horizon-mod", "build", "--wasm"], cwd=stage, check=True
        )
        built = stage / "target/horizon-mod" / package.name
        digest = hashlib.sha256(built.read_bytes()).hexdigest()
        if digest not in reviewed:
            print(
                f"Unreviewed {mod} build {digest}. Keeping the registry package without {lost}.",
                file=sys.stderr,
            )
            return
        with tempfile.TemporaryDirectory(dir=package.parent) as temp:
            pending = Path(temp) / package.name
            shutil.copyfile(built, pending)
            pending.replace(package)
    finally:
        shutil.rmtree(stage)


def rules(home):
    path = home / "config/item_scroller/rules.txt"
    path.parent.mkdir(parents=True, exist_ok=True)
    original = path.read_text().splitlines() if path.exists() else []
    blocked = {f"menu sophisticatedbackpacks:grid_{size}" for size in TIERS}
    lines = [line for line in original if line.strip() not in blocked]
    existing = set(lines)
    wanted = ["menu minecraft:generic_9x4", "menu minecraft:generic_9x6"]
    for size in TIERS:
        menu = f"sophisticatedbackpacks:grid_{size}"
        wanted.extend(f"slot {menu} {slot}" for slot in range(size, size + EXTRA_SLOTS))
    lines.extend(rule for rule in wanted if rule not in existing)
    if lines != original:
        path.write_text("\n".join(lines) + "\n")


def native(root):
    terminal(root)
    # Trinkets hooks three game functions, so it names one exact Horizon build. In 0ee5716 both totem
    # functions are unchanged, and drop_inventory only gained a parameter the hook does not read.
    patch(
        root / "trinkets/horizon-mod.toml",
        "462d100ead0293810116123567a482d6b93b47b36a5d126ec542625e61d21bde",
        [
            (
                'horizon = "0342a42bd8279d6d5ba4b06ef6f3271b797f5667"',
                'horizon = "0ee5716f88bfaa425dfff7755b64244b5e99f17d"',
            )
        ],
    )
    # Client-side success suppresses UseItem, even for an unrelated block behind water.
    patch(
        root / "fluxnetworks/src/lib.rs",
        "c608efd459fdd76a69dc3f1cf5aa7e66ef78e2157b72adae4572e3ba62391e1d",
        [
            (
                """let HostSide::Server(server) = host else {
        *event.cancellation_result = mod_api::InteractionResult::Success;
        return Flow::Cancel;
    };""",
                """let HostSide::Server(server) = host else {
        if let HostSide::Client(client) = host
            && click.hand == Hand::Main
            && let Some(level) = client.level(client.dimension())
            && let Some(block) = level.block(&*client, click.pos)
            && crate::runtime::menu_device_kind(&block.id(&*client)).is_some()
        {
            *event.cancellation_result = mod_api::InteractionResult::Success;
            return Flow::Cancel;
        }
        return Flow::Continue;
    };""",
            ),
        ],
    )
    # The world pack supplies the hoglin and barter replacements. Other add-ons are optional.
    patch(
        root / "farmersdelight/src/lib.rs",
        "463ab3687a782a60291e72ba249ed4e9dfa3995617c3d1d6c233dce343c0a35b",
        [
            (
                "addon_loot(event.id, event.table);",
                "addon_loot(event.id, event.table, _context);",
            ),
            (
                "fn addon_loot(id: &str, table: &mut mod_api::serde_json::Value)",
                "fn addon_loot(id: &str, table: &mut mod_api::serde_json::Value, cx: &dyn DataLoadContext)",
            ),
            (
                "extra.extend(refs.iter().map(|r| r.to_string()));",
                """for &reference in refs {
        if let Some((namespace, _)) = reference.split_once(':')
            && cx.mods().iter().any(|p| p.namespaces().any(|n| n == namespace))
        {
            extra.push(reference.to_string());
        }
    }""",
            ),
        ],
    )
    core = root / "sophisticatedcore"
    menus = core / "data/sophisticatedbackpacks/horizon/menu"
    menus.mkdir(parents=True, exist_ok=True)
    register = []
    for capacity, (columns, upgrades) in TIERS.items():
        name = f"grid_{capacity}"
        (menus / f"{name}.json").write_text(
            json.dumps({"slots": capacity + EXTRA_SLOTS})
        )
        register.append(
            f'r.menu_part("sophisticatedbackpacks:{name}", grid::Grid {{ slots: {capacity}, columns: {columns}, upgrades: {upgrades}, shared: self.shared.clone() }});'
        )
        register.append(
            f'r.menu_screen_extras("sophisticatedbackpacks:{name}", (1..={upgrades}).fold(mod_api::ScreenExtras::new(), |x, i| x.slot_icon({capacity} + i, "sophisticatedcore:container/slot/upgrade")));'
        )
    src = core / "src"
    targets = core / "assets/sophisticatedcore/jei_horizon/transfer_targets.json"
    targets.parent.mkdir(parents=True, exist_ok=True)
    targets.write_text(
        json.dumps(
            {
                "targets": [
                    {
                        "menu": f"sophisticatedbackpacks:grid_{n}",
                        "categories": ["minecraft:crafting"],
                    }
                    for n in TIERS
                ]
            }
        )
    )
    for name in (
        "bag.rs",
        "clicks.rs",
        "grid.rs",
        "ingredients.rs",
        "transfer.rs",
        "fuel.rs",
        "queue.rs",
        "furnaces.generated.rs",
        "smelting.rs",
    ):
        shutil.copyfile(HERE / name, src / name)
    (src / "tiers.rs").write_text(tiers(core))
    patch(
        src / "upgrades.rs",
        "7d140cfd43103e763ba86de64ca598efef9df3cc4fdc7cc76cafe4d2b6311fbe",
        [
            ("    Hopper,", "    Hopper,\n    Smelting(crate::fuel::Oven),"),
            # The furnaces are items of Sky Trees.
            (
                'if !ns.starts_with("sophisticated") {',
                'if !ns.starts_with("sophisticated") && ns != "sky_trees" {',
            ),
            (
                "    match base {",
                """    if let Some(oven) = crate::fuel::oven(base) {
        // Without a list it cooks raw ores and food (smelting.rs), never stored equipment.
        return u(Kind::Smelting(oven), f, true);
    }
    match base {""",
            ),
            # Every kind of furnace counts against the same limit.
            (
                '["smelting_upgrade", "auto_smelting_upgrade", "smoking_upgrade", "auto_smoking_upgrade", "blasting_upgrade", "auto_blasting_upgrade"]\n        .contains(&path)\n',
                "crate::fuel::oven(path).is_some()\n",
            ),
        ],
    )
    patch(
        src / "crafting.rs",
        "1758257d0a2539706803987f4dbf2e8cd3f14e1e48845ef1c824344f2ec2d0bb",
        [
            (
                "with_storage: bool) -> Keys",
                "with_storage: bool, with_furnaces: bool) -> Keys",
            ),
            (
                "    if with_storage {\n        ids.extend(STORAGE_VANILLA_IDS",
                """    if with_furnaces {
        ids.extend(crate::fuel::FURNACE_ITEMS.iter().map(|s| s.to_string()));
    }
    if with_storage {
        ids.extend(STORAGE_VANILLA_IDS""",
            ),
        ],
    )
    patch(
        src / "ticking.rs",
        "db6ead87fe7fea7050249e15a7216b0b35ac788294ad2077ddad7916fd7537a1",
        [
            (
                "            if c.has(&*host, Kind::Compacting) && compact(host, uuid, c) {",
                """            if crate::smelting::tick(&*host, uuid, c) {
                c.contents_changed = true;
            }
            if c.has(&*host, Kind::Compacting) && compact(host, uuid, c) {""",
            ),
        ],
    )
    patch(
        src / "lib.rs",
        "8c83d6c4827ee8120d2dfdfa47032f86bfb7ace7bb537eb7aa8d07ebdbceb96a",
        [
            (
                "mod menu;",
                "mod menu;\nmod clicks;\nmod grid;\nmod ingredients;\nmod transfer;\nmod fuel;\nmod queue;\nmod tiers;\nmod smelting;",
            ),
            (
                "let items = menu::render(host, s, &c);",
                "menu::render_for(uuid);\n        let items = menu::render(host, s, &c);",
            ),
            (
                "menu::click(host, uuid, &s, &c, ev);",
                "menu::click(host, uuid, &mut s, &c, ev);",
            ),
            # A drag sends one click for each slot. Only its end changes anything.
            (
                "            Outcome::Nothing => None,\n        };",
                """            Outcome::Nothing => None,
            Outcome::Wait => {
                if let Some(cur) = lock(&self.sessions).get_mut(&uuid) {
                    cur.drag = s.drag;
                }
                return;
            }
        };""",
            ),
            (
                "let keys = crafting::keys(r, backpacks, storage_loaded);",
                "\n        ".join(register)
                + '\n        let keys = crafting::keys(r, backpacks, storage_loaded, has("sky_trees"));',
            ),
        ],
    )
    icon = core / "assets/sophisticatedcore/textures"
    sprite = icon / "gui/sprites/container/slot/upgrade.png"
    sprite.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(icon / "item/empty_upgrade_slot.png", sprite)
    # The port has no cursor: each click moves a stack at once. `bag.rs` replaces its view and clicks.
    patch(
        src / "menu.rs",
        "cf308b47d9b0ceec764744bab8b9243faea1857253f691c55e70607fce135b1f",
        [
            ("MenuReplace, PlayerRef, RecipeInput", "MenuReplace, RecipeInput"),
            (
                "Crafting { slot: usize, selected: Option<usize> },",
                "Crafting { slot: usize },",
            ),
            (
                "pub rows: u8,",
                "pub rows: u8,\n    pub wide: bool,\n    pub drag: Option<(i32, Vec<i32>)>,",
            ),
            # The panes that fill unused places would show an empty box.
            (
                """button(host, "minecraft:black_stained_glass_pane", " ", &[])""",
                """let mut pane = item(host, "minecraft:black_stained_glass_pane")?;
    let mut patch = Compound::new();
    patch.insert("minecraft:tooltip_display".into(), Tag::compound([("hide_tooltip", Tag::Byte(1))]));
    let _ = pane.apply_components(&patch);
    Some(pane)""",
            ),
            ("page: 0 }, rows };", "page: 0 }, rows, wide: false, drag: None };"),
            ("page: 0 }, rows: 4 };", "page: 0 }, rows: 4, wide: false, drag: None };"),
            (
                "self.page_rows() * 9",
                "if self.wide { self.slots } else { self.page_rows() * 9 }",
            ),
            (
                "self.rows as usize * 9",
                "self.page_size() + crate::ingredients::CONTROLS + if self.wide { crate::ingredients::BENCH } else { 0 }",
            ),
            (
                "const RESULT: usize = 14;",
                """const RESULT: usize = 14;
#[path = "bag.rs"]
pub(crate) mod bag;
pub use bag::{click, render};
pub(crate) fn render_for(uuid: u128) {
    CRAFT_PLAYER.with(|c| c.set(uuid));
}""",
            ),
            (
                "    View(View),\n    Close,",
                "    View(View),\n    /// A step of a drag. Nothing to show yet.\n    Wait,\n    Close,",
            ),
            (
                "let items = render(host, &s, &c);",
                """render_for(uuid);
    if kind.family == Family::Backpack
        && let Some(key) = host.menu_keys().into_iter()
            .find(|key| key.id(&*host) == format!("sophisticatedbackpacks:grid_{slots}"))
    {
        let title = title(&*host, &st, kind);
        let player = host.player(uuid)?;
        if let Ok(window) = player.open_mod_menu(host, key, Text::literal(title), Vec::new(), None, replace) {
            s.window = window?;
            s.wide = true;
            let items = render(host, &s, &c);
            if host.menu_set_items(uuid, s.window, items).is_err() {
                host.close_menu(uuid);
                return None;
            }
            return Some(s);
        }
    }
    let items = render(host, &s, &c);""",
            ),
        ],
        cuts=[
            ("/// A stored stack as the menu shows it:", "fn player_level("),
            ("/// A click in the session's menu", "/// Opens the menu for a storage"),
        ],
    )


def terminal(root):
    """Tom's terminals get the same clicks as the backpacks."""
    src = root / "toms_storage/src"
    for name in ("clicks.rs", "terminal.rs"):
        shutil.copyfile(Path(__file__).with_name(name), src / name)
    patch(
        src / "lib.rs",
        "815b212788b67e840e63fb9b732eb5c1a8fadb940477a48ff7c8f2a721d2470d",
        [
            ("mod layers;", "mod layers;\nmod clicks;\nmod terminal;"),
            (
                """    /// The crafting terminal's picked item: a click on an empty grid slot puts one of it there.
    pick: Option<ItemStack>,""",
                """    /// The slots of the current drag.
    drag: Option<(i32, Vec<i32>)>,
    /// The search and sort that the list was last ordered by.
    ordered: (String, usize),""",
            ),
            ("pick: None };", "drag: None, ordered: Default::default() };"),
            # Sorting by amount after each click would put another item under the mouse.
            (
                "        s.view = filter_sort(raw, &s.search, s.sort);",
                """        let was = std::mem::replace(&mut s.view, filter_sort(raw, &s.search, s.sort));
        let by = (s.search.clone(), s.sort);
        if s.ordered == by {
            s.view.sort_by_key(|e| was.iter().position(|w| w.key == e.key).unwrap_or(usize::MAX));
        }
        s.ordered = by;""",
            ),
            (
                """item(reader, "minecraft:gray_stained_glass_pane").map(|p| named(p, " ", &[]));""",
                """item(reader, "minecraft:gray_stained_glass_pane").map(|mut p| {
            let mut patch = Compound::new();
            patch.insert("minecraft:tooltip_display".into(), Tag::compound([("hide_tooltip", Tag::Byte(1))]));
            let _ = p.apply_components(&patch);
            p
        });""",
            ),
            (
                "let shown = e.total.min(u64::from(max_stack(reader, &st))) as u32;",
                "let shown = e.total.min(9999) as u32;",
            ),
            (
                """            let lore = vec![format!("Stored: {}", group(e.total))];
            let mut patch = Compound::new();
            patch.insert("minecraft:lore".into(), Tag::List(lore.iter().map(|x| Tag::String(x.as_str().into())).collect()));
            let _ = st.apply_components(&patch);
""",
                """            if e.total > 9999 {
                let mut patch = Compound::new();
                let line = format!("Stored: {}", group(e.total));
                patch.insert("minecraft:lore".into(), Tag::List(vec![Tag::String(line.as_str().into())]));
                let _ = st.apply_components(&patch);
            }
""",
            ),
            (
                "self.craft_result(host, level, s).map(|m| m.output)",
                "terminal::made(host, level, &s.grid).map(|m| m.output)",
            ),
            # A new title opens the menu again, and that takes the stack off the cursor.
            (
                "        let mut sessions = lock(&self.sessions);\n        let Some(s) = sessions.get_mut(&uuid) else { return };\n        let Some((level, invs))",
                "        let retitle = retitle && !terminal::holding(host, uuid);\n        let mut sessions = lock(&self.sessions);\n        let Some(s) = sessions.get_mut(&uuid) else { return };\n        let Some((level, invs))",
            ),
        ],
        cuts=[
            (
                "            out[40] = match &s.pick {",
                "            out[RESULT] = None;",
            ),
            (
                "/// Puts a stack in a player's inventory (`Inventory.add`",
                "/// Puts up to `n` of a stack into the network",
            ),
            ("    fn craft_result(", "    fn open(&self"),
            (
                "    /// StorageTerminalMenu's clicks, without a cursor",
                "    /// WirelessTerminalItem.use",
            ),
        ],
    )


def native_pins():
    pins = tomllib.loads((HERE.parents[1] / "tools/mod-scan.toml").read_text())
    return {p["id"]: p for p in pins["reviewed"] if "upstream" in p}


def unpack(home, root):
    originals = home / "config/skyblock/upstream"
    originals.mkdir(parents=True, exist_ok=True)
    enabled = (home / "horizon-mods.txt").read_text().splitlines()
    for mod, pin in native_pins().items():
        if f"mod.{mod}:true" not in enabled:
            raise SystemExit(f"Enable {mod} before building Skyblock.")
        package = home / "horizon-native-mods" / f"{mod}.hmod"
        original = originals / package.name
        digest = hashlib.sha256(package.read_bytes()).hexdigest()
        if digest == pin["upstream"]:
            if not original.exists():
                shutil.copyfile(package, original)
        elif digest != pin["sha256"] and digest not in pin.get("previous", []):
            raise SystemExit(f"Unexpected {mod} package. Review it before rebuilding.")
        if (
            not original.is_file()
            or hashlib.sha256(original.read_bytes()).hexdigest() != pin["upstream"]
        ):
            raise SystemExit(
                f"Restore the pinned registry package for {mod} before rebuilding."
            )
        with zipfile.ZipFile(original) as archive:
            archive.extractall(root / mod)


def pack(root, output):
    # Stable bytes across builds and zlib versions. Keep licences and compatibility metadata.
    output.mkdir()
    for mod, pin in native_pins().items():
        source = root / mod
        package = output / f"{mod}.hmod"
        with zipfile.ZipFile(package, "w") as archive:
            for file in sorted(source.rglob("*")):
                if file.is_file():
                    info = zipfile.ZipInfo(file.relative_to(source).as_posix())
                    info.create_system = 3
                    archive.writestr(info, file.read_bytes())
        digest = hashlib.sha256(package.read_bytes()).hexdigest()
        if digest != pin["sha256"]:
            raise SystemExit(
                f"Review the new {mod} package before installing: {digest}"
            )


if __name__ == "__main__":
    {
        "native": native,
        "rebuild": rebuild,
        "rules": rules,
        "unpack": unpack,
        "pack": pack,
    }[sys.argv[1]](*map(Path, sys.argv[2:]))
