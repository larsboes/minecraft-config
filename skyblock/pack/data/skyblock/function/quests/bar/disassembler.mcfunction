bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/osmium_compressor=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ingot_refined_obsidian=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/energy_tablet=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/atomic_disassembler=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/atomic_disassembler=true}] run bossbar set skyblock:goal name ["",{"text":"One tool for all: ","color":"yellow"},{"text":"Craft Atomic Disassembler","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/energy_tablet=true}] run bossbar set skyblock:goal name ["",{"text":"One tool for all: ","color":"yellow"},{"text":"Craft Energy Tablet","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ingot_refined_obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"One tool for all: ","color":"yellow"},{"text":"Make Refined Obsidian Ingot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/osmium_compressor=true}] run bossbar set skyblock:goal name ["",{"text":"One tool for all: ","color":"yellow"},{"text":"Craft Osmium Compressor","color":"white"}]
