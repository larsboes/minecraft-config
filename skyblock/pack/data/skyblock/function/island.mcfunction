fill 3 61 3 9 63 9 minecraft:dirt
fill 3 64 3 9 64 9 minecraft:grass_block
setblock 6 61 6 minecraft:bedrock
place feature minecraft:oak 8 65 8
setblock 4 65 8 minecraft:chest[facing=north]
item replace block 4 65 8 container.0 with sky_trees:dirt_sapling 2
item replace block 4 65 8 container.1 with sky_trees:quest_book 1
item replace block 4 65 8 container.2 with minecraft:oak_sapling 2
item replace block 4 65 8 container.3 with minecraft:bone_meal 24
item replace block 4 65 8 container.4 with minecraft:water_bucket 1
item replace block 4 65 8 container.5 with minecraft:water_bucket 1
item replace block 4 65 8 container.6 with minecraft:lava_bucket 1
item replace block 4 65 8 container.7 with minecraft:bread 12
item replace block 4 65 8 container.8 with minecraft:sugar_cane 1
item replace block 4 65 8 container.9 with minecraft:pumpkin_seeds 1
setworldspawn 4 65 4
gamerule minecraft:respawn_radius 0
scoreboard players set #island skyblock 1
forceload remove 0 0
execute as @a run function skyblock:arrive
