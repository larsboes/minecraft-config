bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/soul_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/soul_sand=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/soul_sand=true}] run bossbar set skyblock:goal name ["",{"text":"Lost souls: ","color":"yellow"},{"text":"Grow the Soul Tree for Soul Sand","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/soul_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Lost souls: ","color":"yellow"},{"text":"Craft Soul Sapling","color":"white"}]
