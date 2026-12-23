// Days per season, from datapacks/packs/seasons/calendar.json. A test compares them.
const SEASON_DAYS: u32 = 8u;

// Match the server calendar. Interpolate through the first day of each season.
fn woods_tint(input: MaterialInput) -> vec3<f32> {
    let tint = input.tint.rgb;
    let leaves = input.material == 9u;
    let meadow = input.material == 2u || input.material == 4u || input.material == 5u || input.material == 8u;
    // Leave wood, flowers, snow overlays and untinted leaves alone.
    if frame.dimension != 0 || (!leaves && (!meadow || tint.g <= max(tint.r, tint.b))) {
        return tint;
    }
    let day = frame.day_count % (4u * SEASON_DAYS);
    let at = day / SEASON_DAYS;
    let phase = smoothstep(0.0, 1.0, f32(day % SEASON_DAYS) + frame.day_time);
    let frost = vec3<f32>(0.62, 0.74, 0.77);
    var autumn = mix(tint, vec3<f32>(0.52, 0.42, 0.12), 0.42);
    // Only autumn and the first day of winter show the groves, so only they pay for the noise.
    if leaves && (at == 2u || (at == 3u && phase < 1.0)) {
        let p = input.position.xz + frame.camera_position.xz;
        let grove = mellow_noise(p * 0.045);
        autumn = mix(tint, mix(vec3<f32>(0.58, 0.125, 0.025), vec3<f32>(0.80, 0.42, 0.075), grove), 0.74);
    }
    let palette = array<vec3<f32>, 4>(
        tint * vec3<f32>(1.10, 1.14, 0.97),
        tint * vec3<f32>(0.94, 1.04, 0.93),
        autumn,
        mix(tint, frost, select(0.28, 0.40, leaves))
    );
    return mix(palette[(at + 3u) % 4u], palette[at], phase);
}
