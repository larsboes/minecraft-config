bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/fluxnetworks/basic_flux_storage=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/fluxnetworks/basic_flux_storage=true}] run bossbar set skyblock:goal name ["",{"text":"A lake of power: ","color":"yellow"},{"text":"Craft Basic Flux Storage","color":"white"}]
