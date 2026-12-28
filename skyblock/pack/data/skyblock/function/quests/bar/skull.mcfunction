bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/coal_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/skull_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/wither_skeleton_skull=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/wither_skeleton_skull=true}] run bossbar set skyblock:goal name ["",{"text":"Bad harvest: ","color":"yellow"},{"text":"Grow the Skull Tree for Wither Skeleton Skull","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/skull_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Bad harvest: ","color":"yellow"},{"text":"Craft Skull Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/coal_block=true}] run bossbar set skyblock:goal name ["",{"text":"Bad harvest: ","color":"yellow"},{"text":"Craft 8 Block of Coal","color":"white"}]
