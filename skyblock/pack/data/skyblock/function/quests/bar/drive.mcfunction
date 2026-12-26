bossbar set skyblock:goal max 9
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/quartz_glass=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/energy_acceptor=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/fluix_glass_cable=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/drive=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/cell_component_1k=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/item_storage_cell_1k=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/formation_core=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/annihilation_core=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/terminal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/terminal=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft ME Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/annihilation_core=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft Annihilation Core","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/formation_core=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft Formation Core","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/item_storage_cell_1k=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft 1k Storage Cell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/cell_component_1k=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft 1k Storage Component","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/drive=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft ME Drive","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/fluix_glass_cable=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft ME Glass Cable","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/energy_acceptor=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft Energy Acceptor","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/quartz_glass=true}] run bossbar set skyblock:goal name ["",{"text":"One chest for everything: ","color":"yellow"},{"text":"Craft Quartz Glass","color":"white"}]
