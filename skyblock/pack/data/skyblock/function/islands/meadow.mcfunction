setblock ~ ~ ~ minecraft:grass_block
fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:dirt keep
fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:grass_block keep
fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 minecraft:meadow
place feature minecraft:birch ~2 ~1 ~2
setblock ~-3 ~1 ~3 minecraft:cornflower keep
setblock ~-2 ~1 ~3 minecraft:oxeye_daisy keep
summon minecraft:cow ~-3 ~1 ~-3
summon minecraft:cow ~-2 ~1 ~-3
summon minecraft:sheep ~-1 ~1 ~-3
summon minecraft:sheep ~-3 ~1 ~-2
summon minecraft:chicken ~-2 ~1 ~-2
summon minecraft:chicken ~-1 ~1 ~-2
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2
