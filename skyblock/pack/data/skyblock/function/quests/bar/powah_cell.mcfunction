bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/energy_cable_starter=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/energy_cell_starter=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/energy_cell_starter=true}] run bossbar set skyblock:goal name ["",{"text":"A place for power: ","color":"yellow"},{"text":"Craft Energy Cell (Starter)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/energy_cable_starter=true}] run bossbar set skyblock:goal name ["",{"text":"A place for power: ","color":"yellow"},{"text":"Craft Energy Cable (Starter)","color":"white"}]
