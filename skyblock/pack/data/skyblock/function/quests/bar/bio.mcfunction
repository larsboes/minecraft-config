bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/hay_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/bio_fuel_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/bio_fuel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanismgenerators/bio_generator=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanismgenerators/bio_generator=true}] run bossbar set skyblock:goal name ["",{"text":"Green power: ","color":"yellow"},{"text":"Craft Bio Generator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/bio_fuel=true}] run bossbar set skyblock:goal name ["",{"text":"Green power: ","color":"yellow"},{"text":"Grow the Bio Fuel Tree for Bio Fuel","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/bio_fuel_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Green power: ","color":"yellow"},{"text":"Craft Bio Fuel Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/hay_block=true}] run bossbar set skyblock:goal name ["",{"text":"Green power: ","color":"yellow"},{"text":"Craft 8 Hay Block","color":"white"}]
