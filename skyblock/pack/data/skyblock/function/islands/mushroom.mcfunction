setblock ~ ~ ~ minecraft:mycelium
fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:dirt keep
fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:mycelium keep
fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 minecraft:mushroom_fields
place feature minecraft:huge_red_mushroom ~2 ~1 ~2
setblock ~-3 ~1 ~3 minecraft:red_mushroom keep
summon minecraft:mooshroom ~-3 ~1 ~-3
summon minecraft:mooshroom ~-2 ~1 ~-3
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2
