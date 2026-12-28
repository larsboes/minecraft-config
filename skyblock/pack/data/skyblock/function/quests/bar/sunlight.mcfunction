bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanismgenerators/solar_panel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanismgenerators/solar_generator=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanismgenerators/solar_generator=true}] run bossbar set skyblock:goal name ["",{"text":"Power from the sun: ","color":"yellow"},{"text":"Craft Solar Generator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanismgenerators/solar_panel=true}] run bossbar set skyblock:goal name ["",{"text":"Power from the sun: ","color":"yellow"},{"text":"Craft 3 Solar Panel","color":"white"}]
