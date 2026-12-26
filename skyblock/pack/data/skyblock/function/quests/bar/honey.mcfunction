bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/sugar=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/honey_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/honeycomb=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/honeycomb=true}] run bossbar set skyblock:goal name ["",{"text":"Sweet tree: ","color":"yellow"},{"text":"Grow the Honey Tree for Honeycomb","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/honey_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Sweet tree: ","color":"yellow"},{"text":"Craft Honey Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/sugar=true}] run bossbar set skyblock:goal name ["",{"text":"Sweet tree: ","color":"yellow"},{"text":"Craft 8 Sugar","color":"white"}]
