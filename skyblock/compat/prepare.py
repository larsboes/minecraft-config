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
TIERS = {27: 9, 45: 15, 54: 14, 81: 14, 108: 16, 120: 15}


def patch(path, digest, edits):
    if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        raise SystemExit(
            f"Review the changed {path.parent.parent.name}/{path.name} before building."
        )
    text = path.read_text()
    for before, after in edits:
        if text.count(before) != 1:
            raise SystemExit(f"Expected one occurrence of {before!r} in {path.name}.")
        text = text.replace(before, after)
    path.write_text(text)


def jei(root):
    src = root / "src"
    patch(
        src / "index.rs",
        "d2218f85fc73a65f62aefc8d7a0e0fadcfe1768a4f9f0390f8206798afe814f7",
        [
            (
                "struct Builder<'a> {",
                '#[path = "skyblock.rs"] mod skyblock;\nstruct Builder<\'a> {',
            ),
            ("if names {", "if names || (stage == 0 && skyblock::tier(r)) {"),
            (
                "let examples = special_examples(b, cat, r, src);",
                """if skyblock::tier(r) {
                return skyblock::display(b, cat, r).into_iter().collect();
            }
            let examples = special_examples(b, cat, r, src);""",
            ),
        ],
    )
    shutil.copyfile(HERE / "jei.rs", src / "skyblock.rs")


def install_jei(home):
    package = home / "horizon-mods/jei_horizon.hmod"
    original = "588612bdddc31559874a7185d1e8307321382437adbe104dd18fa4c557dd306b"
    pins = tomllib.loads((HERE.parents[1] / "tools/mod-scan.toml").read_text())
    reviewed = {p["sha256"] for p in pins["reviewed"] if p["id"] == "jei_horizon"}
    digest = hashlib.sha256(package.read_bytes()).hexdigest()
    if digest in reviewed:
        return
    if digest != original:
        raise SystemExit(
            "Install the pinned JEI 0.5.0 registry package before building."
        )
    # Cargo includes the absolute SDK path in symbol names. See docs/releases.md.
    stage = Path("/tmp/skyblock-jei")
    try:
        stage.mkdir(mode=0o700)
    except FileExistsError:
        raise SystemExit(
            f"JEI build folder in use: {stage}. Check for an interrupted build."
        ) from None
    try:
        with zipfile.ZipFile(package) as archive:
            archive.extractall(stage)
        jei(stage)
        subprocess.run(
            ["cargo", "horizon-mod", "build", "--wasm"], cwd=stage, check=True
        )
        built = stage / "target/horizon-mod" / package.name
        digest = hashlib.sha256(built.read_bytes()).hexdigest()
        if digest not in reviewed:
            print(
                f"Unreviewed JEI build {digest}. Keeping registry JEI without the backpack display.",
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
    text = path.read_text() if path.exists() else ""
    menus = ["minecraft:generic_9x4", "minecraft:generic_9x6"]
    menus.extend(f"sophisticatedbackpacks:grid_{size}" for size in TIERS)
    missing = [f"menu {m}" for m in menus if f"menu {m}" not in text.splitlines()]
    if missing:
        with path.open("a") as out:
            if text and not text.endswith("\n"):
                out.write("\n")
            out.writelines(f"{rule}\n" for rule in missing)


def native(root):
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
    for capacity, columns in TIERS.items():
        name = f"grid_{capacity}"
        (menus / f"{name}.json").write_text(json.dumps({"slots": capacity + 9 + 12}))
        register.append(
            f'r.menu_part("sophisticatedbackpacks:{name}", grid::Grid({capacity}, {columns}, self.shared.clone()));'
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
    for name in ("grid.rs", "ingredients.rs", "bench.rs", "transfer.rs"):
        shutil.copyfile(HERE / name, src / name)
    patch(
        src / "lib.rs",
        "8c83d6c4827ee8120d2dfdfa47032f86bfb7ace7bb537eb7aa8d07ebdbceb96a",
        [
            ("mod menu;", "mod menu;\nmod grid;\nmod ingredients;\nmod transfer;"),
            (
                "let items = menu::render(host, s, &c);",
                "menu::render_for(uuid);\n        let items = menu::render(host, s, &c);",
            ),
            (
                "let keys = crafting::keys",
                "\n        ".join(register) + "\n        let keys = crafting::keys",
            ),
        ],
    )
    # The existing click handlers use page_size and own_slots for every inventory offset.
    # Their crafting view uses nine-column coordinates, including its result slot.
    patch(
        src / "menu.rs",
        "cf308b47d9b0ceec764744bab8b9243faea1857253f691c55e70607fce135b1f",
        [
            ("pub rows: u8,", "pub rows: u8,\n    wide: bool,"),
            ("page: 0 }, rows };", "page: 0 }, rows, wide: false };"),
            ("page: 0 }, rows: 4 };", "page: 0 }, rows: 4, wide: false };"),
            (
                "self.page_rows() * 9",
                "if self.wide { self.slots } else { self.page_rows() * 9 }",
            ),
            (
                "self.rows as usize * 9",
                """self.page_size() + crate::ingredients::CONTROLS + if self.wide { crate::ingredients::BENCH } else { 0 }
    }
    fn cell(&self, cell: usize) -> usize {
        if self.wide { crate::ingredients::cell(self.slots, cell) } else { cell }""",
            ),
            (
                "const RESULT: usize = 14;",
                'const RESULT: usize = 14;\n#[path = "bench.rs"] pub(crate) mod bench;\npub(crate) fn render_for(uuid: u128) { CRAFT_PLAYER.with(|c| c.set(uuid)); }',
            ),
            ("slot: j, selected: None", "slot: j, selected: Some(0)"),
            (
                "let fill = filler(&*host);",
                """let fill = filler(&*host);
    if s.wide {
        out[s.control() + crate::ingredients::CONTROLS..].fill(fill.clone());
    }""",
            ),
            (
                "// One of an inventory stack into the selected (or first empty) grid cell.",
                """if s.loc == Loc::Inv(inv) {
            return (Outcome::Nothing, Some("Close this backpack before crafting with it"));
        }""",
            ),
            (
                'button(&*host, "minecraft:paper", &name, &["Click: next page", "Right-click: previous page"])',
                """button(&*host, "minecraft:paper", &name, &["Click: next page", "Right-click: previous page"])
            } else if bench::shortcut(&*host, c).is_some() {
                button(&*host, "minecraft:crafting_table", "Craft from backpack", &["Click to open the 3x3 grid"])""",
            ),
            (
                "let n = s.pages();",
                """let n = s.pages();
        if n == 1 && let Some(slot) = bench::shortcut(&*host, &c) {
            return (Outcome::View(View::Crafting { slot, selected: Some(0) }), None);
        }""",
            ),
            (
                "Click an item in your inventory to put one here",
                "Click a backpack or inventory item to place one here",
            ),
            (
                "Click to select, then click an item in your inventory",
                "Select, then click a backpack or inventory item",
            ),
            (
                'out[base + 4] = button(&*host, "minecraft:crafting_table", "Crafting",',
                """bench::show(&*host, s, c, &mut out);
            out[base + 4] = button(&*host, "minecraft:crafting_table", "Click a stack to fill the green cell",""",
            ),
            (
                "    (Outcome::Nothing, None)\n}\n\n/// Opens the menu",
                "    bench::click(s, c, i, up, grid, &*host)\n}\n\n/// Opens the menu",
            ),
            # A partial refill can turn leftover iron into a different recipe.
            (
                "let before = upgrades::grid(&*host, &up);",
                """let before = upgrades::grid(&*host, &up);
            let stock = c.slots.clone();
            let remainders = grid.clone();""",
            ),
            (
                "            upgrades::set_grid(&*host, &mut up, &grid);\n        }\n        if crafted == 0",
                """            if grid.iter().zip(&before).any(|(now, old)| now.is_none() && old.is_some()) {
                c.slots = stock;
                grid = remainders;
            }
            upgrades::set_grid(&*host, &mut up, &grid);
        }
        if crafted == 0""",
            ),
            ("out[cell] = match", "out[s.cell(cell)] = match"),
            ("out[12] =", "out[s.cell(12)] ="),
            ("out[13] =", "out[s.cell(13)] ="),
            ("out[RESULT] =", "out[s.cell(RESULT)] ="),
            ("position(|&g| g == i)", "position(|&g| s.cell(g) == i)"),
            ("if i == RESULT {", "if i == s.cell(RESULT) {"),
            (
                "let items = render(host, &s, &c);",
                """if kind.family == Family::Backpack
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
        elif digest != pin["sha256"]:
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
        "jei": install_jei,
        "rules": rules,
        "unpack": unpack,
        "pack": pack,
    }[sys.argv[1]](*map(Path, sys.argv[2:]))
