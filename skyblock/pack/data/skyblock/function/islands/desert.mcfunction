setblock ~ ~ ~ minecraft:sand
fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:sandstone keep
fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:sand keep
fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 minecraft:desert
place feature minecraft:cactus ~2 ~1 ~2
setblock ~-3 ~1 ~3 minecraft:dead_bush keep
summon minecraft:rabbit ~-3 ~1 ~-3
summon minecraft:rabbit ~-2 ~1 ~-3
summon minecraft:camel ~-1 ~1 ~-3
summon minecraft:camel ~-3 ~1 ~-2
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2
