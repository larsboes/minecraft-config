bossbar set skyblock:goal max 9
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/sand_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/sand=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/gold_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/raw_gold=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/gold_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/quartz_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/quartz=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/certus_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/certus_quartz_crystal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/certus_quartz_crystal=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Grow the Certus Quartz Tree for Certus Quartz Crystal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/certus_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Craft Certus Quartz Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/quartz=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Grow the Quartz Tree for Nether Quartz","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/quartz_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Craft Quartz Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/gold_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Smelt 8 Gold Ingot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/raw_gold=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Grow the Gold Tree for Raw Gold","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/gold_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Craft Gold Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/sand=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Grow the Sand Tree for Sand","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/sand_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Certus without meteorites: ","color":"yellow"},{"text":"Craft Sand Sapling","color":"white"}]
