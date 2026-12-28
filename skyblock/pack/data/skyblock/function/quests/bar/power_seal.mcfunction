bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/crystal_nitro=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/energy_cell_spirited=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/solar_panel_spirited=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/battery_spirited=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/reactor_spirited=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/blazing_crystal_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/uraninite_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/fluxnetworks/herculean_flux_storage=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/fluxnetworks/flux_controller=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/power_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/power_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Craft Seal of Power","color":"white"}]
execute unless entity @s[advancements={skyblock:had/fluxnetworks/flux_controller=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Flux Controller","color":"white"}]
execute unless entity @s[advancements={skyblock:had/fluxnetworks/herculean_flux_storage=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Herculean Flux Storage","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/uraninite_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Block Of Uraninite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/blazing_crystal_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Block Of Blazing Crystal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/reactor_spirited=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Reactor (Spirited)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/battery_spirited=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Battery (Spirited)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/solar_panel_spirited=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Solar Panel (Spirited)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/energy_cell_spirited=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Energy Cell (Spirited)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/crystal_nitro=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of Power: ","color":"yellow"},{"text":"Get 1 Nitro Crystal","color":"white"}]
