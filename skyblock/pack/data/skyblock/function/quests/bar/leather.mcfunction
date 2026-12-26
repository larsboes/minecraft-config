bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/wheat_seeds=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/wheat=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/leather_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/leather=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/leather=true}] run bossbar set skyblock:goal name ["",{"text":"No cows harmed: ","color":"yellow"},{"text":"Grow the Leather Tree for Leather","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/leather_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"No cows harmed: ","color":"yellow"},{"text":"Craft Leather Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/wheat=true}] run bossbar set skyblock:goal name ["",{"text":"No cows harmed: ","color":"yellow"},{"text":"Harvest 8 Wheat","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/wheat_seeds=true}] run bossbar set skyblock:goal name ["",{"text":"No cows harmed: ","color":"yellow"},{"text":"Get Wheat Seeds","color":"white"}]
