bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/experience_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/experience_bottle=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/experience_bottle=true}] run bossbar set skyblock:goal name ["",{"text":"Wisdom grows on trees: ","color":"yellow"},{"text":"Grow the Experience Tree for Bottle o' Enchanting","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/experience_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Wisdom grows on trees: ","color":"yellow"},{"text":"Craft Experience Sapling","color":"white"}]
