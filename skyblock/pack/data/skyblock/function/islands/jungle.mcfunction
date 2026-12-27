setblock ~ ~ ~ minecraft:grass_block
fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:dirt keep
fill ~-4 ~ ~-4 ~4 ~ ~4 minecraft:grass_block keep
fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 minecraft:jungle
place feature minecraft:jungle_tree ~2 ~1 ~2
setblock ~-3 ~1 ~3 minecraft:bamboo keep
setblock ~-2 ~1 ~3 minecraft:fern keep
summon minecraft:parrot ~-3 ~1 ~-3
summon minecraft:parrot ~-2 ~1 ~-3
summon minecraft:ocelot ~-1 ~1 ~-3
summon minecraft:ocelot ~-3 ~1 ~-2
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2
