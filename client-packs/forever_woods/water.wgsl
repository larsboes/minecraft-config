// Clear water for Forever Woods: refraction with depth absorption and the engine's planar mirror.
// Softlight's screen-space reflection and sky stay the fallback where the mirror does not apply.
override clear_water: bool = true;
override water_mirror: bool = true;
override water_clarity: f32 = 1.0;
override water_saturation: f32 = 1.6;
override mirror_strength: f32 = 0.6;

fn woods_scene_distance(uv: vec2<f32>) -> f32 {
    let size = vec2<f32>(textureDimensions(opaque_depth));
    let texel = vec2<i32>(clamp(uv * size, vec2<f32>(0.0), size - 1.0));
    let depth = textureLoad(opaque_depth, texel, 0);
    return select(frame.far, length(world_from_screen(uv, depth)), depth > 0.0);
}

fn woods_behind(uv: vec2<f32>) -> vec3<f32> {
    let size = vec2<f32>(textureDimensions(opaque_color));
    let texel = vec2<i32>(clamp(uv * size, vec2<f32>(0.0), size - 1.0));
    return textureLoad(opaque_color, texel, 0).rgb;
}

// `body` is the lit water colour that in-scattering tends to. `tint` sets which channels the water absorbs.
fn woods_water(input: MaterialInput, view_dir: vec3<f32>, wn: vec3<f32>, fresnel: f32,
               body: vec3<f32>, tint: vec3<f32>, lm_sky: f32, sun_shadow: f32) -> vec3<f32> {
    let water_dist = length(input.position);
    // Saturate the biome colour so lakes read blue-green, not grey.
    let water_body = max(mix(vec3<f32>(dot(body, vec3<f32>(0.2126, 0.7152, 0.0722))), body, water_saturation), vec3<f32>(0.0));

    // Refraction: bend the lookup by the ripple, but never onto something in front of the water.
    let bend = wn.xz * vec2<f32>(0.03, -0.03) * (1.0 - smoothstep(16.0, 64.0, water_dist));
    var uv = clamp(input.screen + bend, vec2<f32>(0.0), vec2<f32>(1.0));
    var scene_dist = woods_scene_distance(uv);
    if scene_dist < water_dist + 0.1 {
        uv = input.screen;
        scene_dist = woods_scene_distance(uv);
    }
    let path = clamp(scene_dist - water_dist, 0.0, 64.0);

    // Beer-Lambert absorption per block of path. Dark tint channels absorb faster.
    let sigma = -log(clamp(tint, vec3<f32>(0.04), vec3<f32>(0.95))) * (0.22 / max(water_clarity, 0.1));
    let transmit = exp(-sigma * path);
    let scatter = 1.0 - exp(-dot(sigma, vec3<f32>(1.0 / 3.0)) * path);
    let refracted = woods_behind(uv) * transmit + water_body * scatter;

    // Reflection: the planar mirror near its plane, else Softlight's screen-space march and sky.
    var reflected = mellow_get_reflection(input.position, view_dir, wn, fresnel, input.normal.y, lm_sky, true, sun_shadow);
    let world_y = input.position.y + frame.camera_position.y;
    let on_plane = (1.0 - smoothstep(0.1, 0.4, abs(world_y - frame.water_plane))) * smoothstep(0.95, 0.995, input.normal.y);
    if water_mirror && frame.has_reflection == 1u && on_plane > 0.0 {
        let mirror_uv = clamp(input.screen + bend * 2.0, vec2<f32>(0.0), vec2<f32>(1.0));
        let mirror = textureSampleLevel(reflection, reflection_sampler, mirror_uv, 0.0);
        // Alpha 0 is sky: keep Softlight's sky and sun there.
        // The engine's mirror is brighter than Softlight's lit scene. Dim it and tint it like the water.
        let mirror_rgb = mirror.rgb * mirror_strength * mix(vec3<f32>(1.0), normalize(water_body + 0.001) * 1.732, 0.35);
        reflected = mix(reflected, mix(reflected, mirror_rgb, mirror.a), on_plane);
    }
    return mix(refracted, reflected, fresnel);
}
