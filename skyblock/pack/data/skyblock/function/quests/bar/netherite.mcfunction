bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/netherite_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherite_scrap=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherite_ingot=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Ancient wood: ","color":"yellow"},{"text":"Craft Netherite Ingot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_scrap=true}] run bossbar set skyblock:goal name ["",{"text":"Ancient wood: ","color":"yellow"},{"text":"Grow the Netherite Tree for Netherite Scrap","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/netherite_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Ancient wood: ","color":"yellow"},{"text":"Craft Netherite Sapling","color":"white"}]
