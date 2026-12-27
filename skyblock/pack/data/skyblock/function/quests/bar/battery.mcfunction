bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/basic_energy_cube=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/basic_energy_cube=true}] run bossbar set skyblock:goal name ["",{"text":"Saved for later: ","color":"yellow"},{"text":"Craft Basic Energy Cube","color":"white"}]
