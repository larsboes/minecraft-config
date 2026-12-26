setblock ~ ~ ~ minecraft:grass_block
fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:mud keep
fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:grass_block keep
fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 minecraft:swamp
place feature minecraft:swamp_oak ~2 ~1 ~2
setblock ~-3 ~1 ~3 minecraft:blue_orchid keep
setblock ~-2 ~1 ~3 minecraft:brown_mushroom keep
summon minecraft:frog ~-3 ~1 ~-3
summon minecraft:frog ~-2 ~1 ~-3
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2
