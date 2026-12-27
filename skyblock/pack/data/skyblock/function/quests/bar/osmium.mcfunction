bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/iron_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/osmium_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/raw_osmium=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/raw_osmium=true}] run bossbar set skyblock:goal name ["",{"text":"Osmium orchard: ","color":"yellow"},{"text":"Grow the Osmium Tree for Raw Osmium","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/osmium_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Osmium orchard: ","color":"yellow"},{"text":"Craft Osmium Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Osmium orchard: ","color":"yellow"},{"text":"Smelt 8 Iron Ingot","color":"white"}]
