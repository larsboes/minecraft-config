# Steady Scroll

A client-only Horizon wasm mod for the hotbar on macOS. One turn of the wheel can send many small
scroll events there, and the game counts each of them, so the hotbar skips slots. This mod moves one
slot, then ignores more of the same for a short pause. Turning back counts at once.

It also corrects scrolling with Shift held, which macOS reports as a sideways turn and vanilla reads backwards.

It acts only on the hotbar. Lists, chests, the spectator's flying speed and mods that take the wheel
first, such as Zoom, keep their behaviour. Nothing runs on a tick or a frame.

## Settings

Open Options → Mods → Steady Scroll → Config. The default is in [lib.rs](src/lib.rs).

- **Pause between slots**: higher is calmer, lower is faster. 0 turns the mod off.

The mod replaces the game's mouse wheel sensitivity for the hotbar. That option still applies to lists.

## Build and install

Use the [development toolchain](../../README.md#develop). Close the matching game before installation.

```sh
./forever build steady_scroll
H="${HORIZON_GAME_HOME:?Set the separate game directory}"
cp mods/steady_scroll/target/horizon-mod/steady_scroll.hmod "$H/horizon-mods/"
grep -q '^mod.steady_scroll:' "$H/horizon-mods.txt" || echo 'mod.steady_scroll:true' >> "$H/horizon-mods.txt"
```

Each [release](../../docs/releases.md#install-a-release) holds the mod as a single file. It is not in the guest ZIP.
