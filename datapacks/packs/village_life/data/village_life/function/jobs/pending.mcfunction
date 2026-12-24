execute if entity @e[type=minecraft:marker,tag=vl.decor,distance=..0.01,limit=1] run return run function village_life:jobs/cancel
execute if block ~ ~ ~ minecraft:composter run return run function village_life:jobs/pending_0
execute if block ~ ~ ~ minecraft:barrel run return run function village_life:jobs/pending_1
execute if block ~ ~ ~ minecraft:loom run return run function village_life:jobs/pending_2
execute if block ~ ~ ~ minecraft:smoker run return run function village_life:jobs/pending_3
execute if block ~ ~ ~ minecraft:cauldron run return run function village_life:jobs/pending_4
execute if block ~ ~ ~ minecraft:water_cauldron run return run function village_life:jobs/pending_4
execute if block ~ ~ ~ minecraft:lava_cauldron run return run function village_life:jobs/pending_4
execute if block ~ ~ ~ minecraft:powder_snow_cauldron run return run function village_life:jobs/pending_4
execute if block ~ ~ ~ minecraft:smithing_table run return run function village_life:jobs/pending_5
execute if block ~ ~ ~ minecraft:blast_furnace run return run function village_life:jobs/pending_6
execute if block ~ ~ ~ minecraft:grindstone run return run function village_life:jobs/pending_7
execute if block ~ ~ ~ minecraft:fletching_table run return run function village_life:jobs/pending_8
execute if block ~ ~ ~ minecraft:brewing_stand run return run function village_life:jobs/pending_9
execute if block ~ ~ ~ minecraft:lectern run return run function village_life:jobs/pending_10
execute if block ~ ~ ~ minecraft:cartography_table run return run function village_life:jobs/pending_11
execute if block ~ ~ ~ minecraft:stonecutter run return run function village_life:jobs/pending_12
