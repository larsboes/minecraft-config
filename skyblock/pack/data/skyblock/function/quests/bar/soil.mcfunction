bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/sugar_cane=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/slime_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/slime_ball=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/rich_soil=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/rich_soil=true}] run bossbar set skyblock:goal name ["",{"text":"Good dirt: ","color":"yellow"},{"text":"Craft Rich Pot Soil","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/slime_ball=true}] run bossbar set skyblock:goal name ["",{"text":"Good dirt: ","color":"yellow"},{"text":"Grow the Slime Tree for Slimeball","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/slime_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Good dirt: ","color":"yellow"},{"text":"Craft Slime Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/sugar_cane=true}] run bossbar set skyblock:goal name ["",{"text":"Good dirt: ","color":"yellow"},{"text":"Harvest 8 Sugar Cane","color":"white"}]
