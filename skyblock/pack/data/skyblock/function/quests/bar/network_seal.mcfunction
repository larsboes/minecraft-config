bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/controller=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/quantum_ring=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/quantum_link=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/wireless_crafting_terminal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/item_storage_cell_64k=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/molecular_assembler=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/pattern_provider=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/spatial_pylon=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/dense_energy_cell=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/network_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/network_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Craft Seal of the Network","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/dense_energy_cell=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 Dense Energy Cell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/spatial_pylon=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 Spatial Pylon","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/pattern_provider=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 ME Pattern Provider","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/molecular_assembler=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 Molecular Assembler","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/item_storage_cell_64k=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 64k ME Item Storage Cell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/wireless_crafting_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 Wireless Crafting Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/quantum_link=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 ME Quantum Link Chamber","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/quantum_ring=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 ME Quantum Ring","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/controller=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Network: ","color":"yellow"},{"text":"Get 1 ME Controller","color":"white"}]
