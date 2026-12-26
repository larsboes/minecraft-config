bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/ingot_osmium=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanismgenerators/heat_generator=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanismgenerators/heat_generator=true}] run bossbar set skyblock:goal name ["",{"text":"First power: ","color":"yellow"},{"text":"Craft Heat Generator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ingot_osmium=true}] run bossbar set skyblock:goal name ["",{"text":"First power: ","color":"yellow"},{"text":"Smelt 1 Osmium Ingot","color":"white"}]
