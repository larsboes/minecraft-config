bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/copper_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/raw_copper=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/raw_copper=true}] run bossbar set skyblock:goal name ["",{"text":"Copper canopy: ","color":"yellow"},{"text":"Grow the Copper Tree for Raw Copper","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/copper_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Copper canopy: ","color":"yellow"},{"text":"Craft Copper Sapling","color":"white"}]
