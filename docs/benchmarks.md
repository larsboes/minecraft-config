# Benchmarks

How to measure client and server cost in Horizon, and the results that decisions rest on.
All results are from 2026-12-21 on Horizon `nightly-2026-12-20-c666da0`, a 2560 × 1381 window,
the frame cap at 60 and 12 chunks, unless a row says otherwise. Decisions: [Minecraft.md](Minecraft.md#decisions).

## Measuring without the AFK limit

- Horizon applies `inactivityFpsLimit afk`: after about 30 seconds without human input, the client
  drops to 30 FPS. Agent input does not reset it.
- Before an agent benchmark, run `horizon-ctl options-set inactivityFpsLimit minimized`.
  Afterwards, run `horizon-ctl options-set inactivityFpsLimit afk`.
- Use `horizon-ctl bench <seconds>` for frame times.
- Use `horizon-ctl fly X1 Y1 Z1 X2 Y2 Z2 SECONDS PITCH` for repeatable flights through new chunks.
- Use `horizon-ctl camera pose` for views that leave the player in place. Check that the camera position is air.
- Keep the game window in front. macOS stops drawing a covered window or a locked screen, and `bench` then counts almost no frames.
- Raise the game by its `horizon-client` process. A name match on "horizon" raises the launcher.
- A shader round takes about 15 minutes, one day-night cycle. Set `gamerule advance_time false` and restore it afterwards.
- To compare shaders, use a [hidden second game](../tools/shader-bench.sh). A window follows the display's refresh rate.
- Switch shader packs with `horizon-ctl options-set pickedShaderPack <file name>`, for example `forever_woods.hshader`. The game stores it as `horizon:<id>`.
  A bare id fails silently: the log says `shader pack <id>: No such file or directory` and the game renders without a shader. Check the log or a screenshot after each switch.
  Clicking a pack that is already on turns it off.
- For the server, `horizon-server status` gives TPS and MSPT, and `horizon-server report 30` writes a profile.
  Read timings with `uv run tools/hzperf.py spans FILE` or open the profile with `horizon-ctl profile open FILE`.
  If the recording includes stack samples, filter them with `uv run tools/hzperf.py stacks FILE 20 parse`.
- GPU time varies by about 1 ms between runs, because the sun moves. Run each case twice.

## Shader bench

`horizon-ctl bench 15` in Spectator, GPU ms per frame (median). With no shader pack the GPU takes 5.2 ms.
Every run held 60 FPS.

| Shader | Meadow, sun moving | Lake, time frozen at morning | Look |
| --- | --- | --- | --- |
| Forever Woods, clear water | 7.4 | 9.0, 7.6 | Seasonal tint, clear shore |
| Forever Woods, old water | 6.9, 7.5 | 8.4 | Grey-blue water, strong haze |
| Solistice Shader Lite 1.0.2 | 6.4 | 7.3 | Bright turquoise water, light haze |
| Montarc 1.7.1 | 7.3 | 8.2 | Deep blue water, crisp sky |
| Vanilla Horizon 2.11.1 | 7.3 | — | Close to vanilla |
| Aurora Bloom 0.1.0 | 6.7 | — | Flat |
| Proton 2.3.14 | 10.0 | — | Heaviest. Drew no terrain at night |

Repeated Forever Woods runs differ by up to 1.4 ms, so only Proton is clearly more expensive.
After the water tuning (fog 0.15 → 0.08, saturated water colour, dimmed mirror), the cost stayed within noise:
8.0 ms against 7.9 ms at the same forest view.

### Shallows against Forever Woods (2026-12-21)

Single-player village, time frozen at morning, 15 s per run, GPU ms median.
Each switch was checked in the log and in a screenshot.

| Pack | Runs |
| --- | --- |
| No shader | 8.2 |
| Forever Woods | 9.8, 10.0 |
| Shallows 0.3.52 | 9.8 |

Shallows loads on Horizon `c666da0` and costs the same as Forever Woods within noise; both held 60 FPS.
It looks close to vanilla: bright and neutral. Forever Woods is warmer, with deeper shadows and lit lanterns.
The view had little water, so Shallows' main feature is not judged yet.

## Lower GPU load

Measured on 2026-12-23 during live play in a village on the dedicated server, so the view changed between runs.
2560 × 1382, 60 FPS cap, Forever Woods on. GPU ms median of 4–6 s `horizon-ctl bench` runs.

| Settings | GPU ms |
| --- | --- |
| Before: bloom 0.25, Water Mirror on | 11.9–13.3 |
| Bloom 0, Water Mirror off, 12 chunks | 8.6, 8.4 |
| The same, 8 chunks | 8.5, 8.3, 7.2 |
| The same, 8 chunks, upscaling `quality` | 7.9, 7.2 |
| The same, 12 chunks, upscaling `quality` | 8.3, 9.5 |

- Bloom and Water Mirror give the saving. The bloom pass fell from about 2.5 to 0.08 ms.
- 8 chunks showed no gain beyond the noise. Upscaling showed none in GPU time and draws more power (next table).
- Set both in `shaderpacks/.horizon-options/forever_woods.txt` as `bloom=0` and `water_mirror=0`. Then reload the pack:
  set `pickedShaderPack` to empty, wait 4 seconds, and set it again. After a 0.5-second wait the pack stayed off
  while the settings file showed it as on. Check that `shader_passes` in `bench` is not null.

GPU power during the same session, `macmon pipe`, mean of 5 samples, alternating rounds. The player moved at times.
The GPU stayed at 69–73 °C and the CPU at 59–61 °C. macOS recorded no thermal warning.

| Settings | GPU W |
| --- | --- |
| Base, 60 FPS | 7.3, 8.0 |
| LOD 16 instead of 32 chunks | 6.5, 7.1 |
| Upscaling `quality` | 11.1, 13.0 |
| 60 FPS cap, second series | 7.4, 11.1, 9.3 |
| 50 FPS cap, second series | 12.0, 7.4, 8.9 |

Keep upscaling off. A 50 FPS cap showed no saving. LOD 16 saves about 0.9 W and shortens the view.

## Lighter Forever Woods

Measured on 2026-12-23 in a game window: local dedicated server, 1920 × 1080, frozen morning,
no frame cap, two alternating rounds. GPU ms median of the whole frame. The old pack's rounds differ by up to 0.05 ms.

| Pack | Village | Covered street |
| --- | --- | --- |
| Before | 4.12, 4.07 | 3.61, 3.63 |
| Now: speed patches, shadows to 64 blocks | 3.59, 3.65 | 3.19, 3.18 |
| The same without a vertex stage, Shadow Cache on, standing still | 3.29 | 2.82, 2.83 |

One change at a time, one round, against 3.98 and 3.51 ms with the speed patches alone:

| Change | Village | Covered street |
| --- | --- | --- |
| Shadows to 64 instead of 96 blocks | 3.61 | 3.16 |
| Leaves cast solid shadows | 3.98 | 3.49 |
| Shadow map 768 instead of 1024 | 3.94 | 3.50 |
| No shadows | 3.16 | 2.73 |

- The shadow distance gives almost all of the gain. The speed patches take 0.06–0.09 ms off the fog pass, 30–45 % of it.
- The speed patches do not change the picture: old against new differs no more than two runs of the old pack.
- The Shadow Cache row does not hold in play. Horizon keeps the map only for the same camera position and the same
  game tick, and only for a pack without `[vertex]` (`ShadowScene` in Horizon's `gfx/external.rs`). Walking redraws it each frame.
  So there is no second pack without wind. The first village run (0.6 ms) was an outlier and is left out.

### Hand pass and water comparison (2026-12-23)

On `c666da0`, **Hand is not the time you save by hiding the hand**. Horizon
[draws it in the world pass](https://github.com/horizon-rust/horizon/blob/c666da0ce8ba97d5542e9d321d40f9df10455e29/crates/horizon-client-render/src/gfx.rs#L13174-L13183)
when no intermediate work separates them. With Forever Woods or Shallows the profiler showed a separate
[overlay pass](https://github.com/horizon-rust/horizon/blob/c666da0ce8ba97d5542e9d321d40f9df10455e29/crates/horizon-client-render/src/gfx.rs#L16148-L16181).
Neither pack is required to draw the hand. With no shader, there was no separate timing.

In a disposable Creative world at 1920 × 1240, four chunks, frozen noon, Forever Woods with bloom off:
run `horizon-ctl gpu-passes on`, then `horizon-ctl bench 4` five times, alternating F1 between runs.
GPU frame medians with the hand and HUD visible were 6.55, 6.14 and 6.02 ms. Hidden: 6.17 and 6.41 ms.
Hand alone reported 1.44–2.57 ms. The frame change stayed inside the 0.53 ms spread of visible runs.
F1 also hides the HUD. This does not isolate a hand-only cost or justify a shader edit.

In short pans across a river and a shallow test lake, Shallows showed the bed more clearly.
Forever Woods gave the water a stronger blue tint and the daytime stall a warmer shadow.
Both showed autumn particles. Neither short sequence established a clear advantage for distant foliage shimmer.
No default changed.

### Where the frame goes

Measured on 2026-12-23 with the [hidden-game method](../tools/shader-bench.sh) on an M4 Pro: a single-player copy, frozen morning.
Each case ran between two base runs. The base repeats within 1–3 %. Frame ms, covered street, rendered at 3840 × 2160:

| Part | ms |
| --- | --- |
| The game without a shader | 3.5 |
| Fixed cost of any shader pack (a bare `material` stage) | 2.6 |
| Our sky, fog, ambient occlusion and tone map | 1.8 |
| Our lighting | 1.9 |
| Shadows to 64 blocks | 0.9 |

Changes at 1920 × 1080, against a frame of 4.6–5.9 ms:

| Change | Frame time |
| --- | --- |
| Far Detail `reduced` instead of `full` (LOD distance 32) | −10 %, −13 % |
| LOD distance 24, 16, 0 | −8 to −12 %, −22 to −30 %, −32 % |
| Full detail distance 8, 16 chunks instead of 12 | −3 %, +2 % |
| Ambient occlusion off (`ssao`) | −6 % |
| Shadow distance 48, 96, 128 instead of 64 blocks | −3 %, +11 to +20 %, +25 % |
| Moving Leaves & Grass on | +1 to +3 % |

- **LOD distance is 16 and Far Detail `reduced`.** The shorter view hides the far hills. To see them again, set LOD distance to 32:
  `reduced` then still saves 10–13 % and draws them slightly coarser. The two settings were not measured together.
- **The lighting has no single expensive part.** Coloured lights, shadow lookup, subsurface light, seasonal tint, reflections and
  constant sky colours each changed the frame by 2 % or less at 3840 × 2160. Only removing all of them saves 16 %.
- **Ambient occlusion keeps six samples.** Three save 2–3 % and draw a faint dot pattern on gravel. One sine for all six
  directions saves nothing.

## Forest playtest

Forever Woods, Better Leaves and Forever Nature on the client, joined to the dedicated server in Spectator.
Each row has two 20-second bench runs. Flights ran 30 seconds at 20 blocks per second.

| View | FPS, 1 % low | GPU p50 ms | Server TPS, MSPT mean / P95 |
| --- | --- | --- | --- |
| Base, settled | 60, 59.4–59.6 | 9.6, 9.2 | 20.0, 18 / 19 |
| Forest floor under the canopy | 60, 59.5–59.7 | 12.1, 12.6 | — |
| Flight through new forest chunks | 60, 59.6–59.7, worst frame 17.0 ms | 9.8, 8.5 | 16.5–22.5, up to 52.6 / 90 |
| Taiga, arrival with new chunks | 60, 53.7, worst frame 36 ms | 8.8 | 18.0–20.0, up to 52.6 / 82 |

- The client holds 60 FPS everywhere. At 12.6 ms GPU, dense forest misses the 8.3 ms budget for 120 FPS.
- Chunk generation limits the server. New chunks use about 4 cores for 10–20 seconds.
- The server MSPT of 18 ms at rest came from datapack tick functions (next section).

## Server tick cost

A 30-second profile with one idle spectator put 16.4 of 18.6 ms per tick in `tick_functions`, mostly
command parsing. Horizon parses each function line again every time it runs
([Horizon differences](../datapacks/README.md#horizon-differences)).
The packs then ran about 95 tick lines. They now run 10 tick lines plus scheduled loops.

| Where | Before | After |
| --- | --- | --- |
| Local test world, two 30 s profiles | functions 3.22, 3.31 ms | functions 0.69, 0.68 ms |
| Dedicated server, one idle spectator | MSPT 18.3–19.3 ms, functions 16.4 ms | MSPT 6.6–7.2 ms, functions 2.4 ms |

After the change, a jump into new land held TPS 19.9–20.1 with MSPT P95 29–31.5 ms.

## Forever Wilds generation

Method: on an isolated copy with Tectonic and the three structure packs, run
`pregen start 80 circle X Z` on fresh chunks for each variant. Count saved blocks from Y 48 to 303
in the same 81 chunks. Each pair shows the control first, then Wilds.

| Sample | Result |
| --- | --- |
| A | Oak leaves 18,318 → 36,567. Short grass 439 → 1,020. Ferns 0 → 382. Moss carpet 0 → 248. |
| B | Spruce leaves 18,454 → 27,907. Ferns 254 → 692. Moss carpet 0 → 219. |

The totals repeated exactly after a restart. A Towns and Towers village in Wilds forest kept its
paths, farms and stalls clear. Generation time varied too much between runs to claim a speedup.
