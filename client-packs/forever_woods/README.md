# Forever Woods

A shader pack for Horizon's Shader API 0.2 and the shader of the Forever world. Edit the files here.
The options and the block lists are in [horizon-shaders.toml](horizon-shaders.toml).

| File | Draws |
|---|---|
| `common.wgsl` | shared colours, light, sky, clouds, sun and moon |
| `material.wgsl` | terrain, shadows, puddles and Softlight's water |
| `woods.wgsl` | seasonal leaves and grass |
| `water.wgsl` | clear water |
| `vertex.wgsl` | wind and the water surface |
| `post/sky_clouds_fog.wgsl` | fog, rainbows and ambient occlusion |
| `sky.wgsl`, `entity.wgsl`, `weather.wgsl`, `post/bloom.wgsl`, `tonemap.wgsl` | what the name says |

## Build and measure

Run `tools/install-shader.sh` from the repository root. It builds, tests and installs the pack.
Compare a change with [shader-bench.sh](../../tools/shader-bench.sh). Record it in
[benchmarks.md](../../docs/benchmarks.md#lighter-forever-woods).

## Origin and licence

MIT OR Apache-2.0, see [LICENSE](LICENSE). The textures are part of the original.

- Original: Mellow Shader v3.5, copyright (c) 2026 TheCMK, <https://codeberg.org/TheCMK/mellow-shader>.
- Horizon port: [Softlight 2.3.2](https://github.com/liqttt/softlight-shader) by liqttt.
- Changes in this fork: seasonal tint, clear water, planar mirror, shadow distance option, split wind options,
  speed patches, other defaults.

Mellow's author asks ports to use their own name, logo and screenshots. Keep that when you share this pack.
