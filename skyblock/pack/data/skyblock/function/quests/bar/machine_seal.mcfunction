bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/atomic_disassembler=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ultimate_energy_cube=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ultimate_smelting_factory=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/quantum_entangloporter=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/digital_miner=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/robit=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanismgenerators/advanced_solar_generator=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ingot_refined_glowstone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ingot_refined_obsidian=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/machine_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/machine_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Craft Seal of the Machines","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ingot_refined_obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Refined Obsidian Ingot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ingot_refined_glowstone=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Refined Glowstone Ingot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanismgenerators/advanced_solar_generator=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Advanced Solar Generator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/robit=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Robit","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/digital_miner=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Digital Miner","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/quantum_entangloporter=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Quantum Entangloporter","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ultimate_smelting_factory=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Ultimate Smelting Factory","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ultimate_energy_cube=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Ultimate Energy Cube","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/atomic_disassembler=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Machines: ","color":"yellow"},{"text":"Get 1 Atomic Disassembler","color":"white"}]
