# At the broken log. Fell only a natural tree: climb the trunk and look for grown canopy at its top.
scoreboard players set #tree timber 0
execute if block ~ ~1 ~ #timber:natural_logs positioned ~ ~1 ~ run function timber:climb
execute unless score #tree timber matches 1 run return 0
scoreboard players set #budget timber 160
execute as @a[tag=timber.actor,limit=1] run function timber:axe_budget
execute if score #budget timber matches ..0 as @a[tag=timber.actor,limit=1] run return run title @s actionbar {"text":"Your axe is nearly broken: repair it to fell trees.","color":"red"}
scoreboard players operation #allowed timber = #budget timber
scoreboard players set #kind timber 0
execute if block ~ ~1 ~ minecraft:oak_log run scoreboard players set #kind timber 1
execute if block ~ ~1 ~ minecraft:spruce_log run scoreboard players set #kind timber 2
execute if block ~ ~1 ~ minecraft:birch_log run scoreboard players set #kind timber 3
execute if block ~ ~1 ~ minecraft:jungle_log run scoreboard players set #kind timber 4
execute if block ~ ~1 ~ minecraft:acacia_log run scoreboard players set #kind timber 5
execute if block ~ ~1 ~ minecraft:cherry_log run scoreboard players set #kind timber 6
execute if block ~ ~1 ~ minecraft:poplar_log run scoreboard players set #kind timber 7
execute if block ~ ~1 ~ minecraft:mangrove_log run scoreboard players set #kind timber 8
execute if block ~ ~1 ~ minecraft:crimson_stem run scoreboard players set #kind timber 9
execute if block ~ ~1 ~ minecraft:warped_stem run scoreboard players set #kind timber 10
scoreboard players set #felled timber 0
function timber:spread
scoreboard players set #planted timber 0
execute if block ~ ~ ~ minecraft:air as @a[tag=timber.actor,limit=1] run function timber:replant
execute if score #felled timber matches 1.. as @a[tag=timber.actor,limit=1] run function timber:wear
