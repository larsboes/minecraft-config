schedule function timber:scan 4t replace
# A player who broke a natural log since the last scan gets a timber score of 1.
execute as @a[scores={timber.mined.oak_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.spruce_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.birch_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.jungle_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.acacia_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.dark_oak_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.mangrove_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.cherry_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.pale_oak_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.poplar_log=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.crimson_stem=1..}] run scoreboard players set @s timber 1
execute as @a[scores={timber.mined.warped_stem=1..}] run scoreboard players set @s timber 1
# Mode always (unset or 0): fell unless sneaking. Mode sneaking (1): fell only while sneaking.
execute as @a[scores={timber=1}] unless score @s timber.mode matches 1.. unless score @s timber.sneak matches 1.. if items entity @s weapon.mainhand #minecraft:axes at @s run function timber:find
execute as @a[scores={timber=1,timber.mode=1,timber.sneak=1..}] if items entity @s weapon.mainhand #minecraft:axes at @s run function timber:find
execute as @a[scores={timber=1}] run function timber:clear
scoreboard players reset @a timber.sneak
tag @e[type=minecraft:item,tag=!timber.seen] add timber.seen
