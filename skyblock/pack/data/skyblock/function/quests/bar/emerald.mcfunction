bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/emerald_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/emerald=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/emerald=true}] run bossbar set skyblock:goal name ["",{"text":"Green with envy: ","color":"yellow"},{"text":"Grow the Emerald Tree for Emerald","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/emerald_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Green with envy: ","color":"yellow"},{"text":"Craft Emerald Sapling","color":"white"}]
