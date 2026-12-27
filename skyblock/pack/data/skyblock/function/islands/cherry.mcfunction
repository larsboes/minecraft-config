setblock ~ ~ ~ minecraft:grass_block
fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:dirt keep
fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:grass_block keep
fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 minecraft:cherry_grove
place feature minecraft:cherry ~2 ~1 ~2
setblock ~-3 ~1 ~3 minecraft:pink_petals keep
summon minecraft:pig ~-3 ~1 ~-3
summon minecraft:pig ~-2 ~1 ~-3
summon minecraft:bee ~-1 ~1 ~-3
summon minecraft:bee ~-3 ~1 ~-2
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2
