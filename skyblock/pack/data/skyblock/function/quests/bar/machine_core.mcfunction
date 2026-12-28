bossbar set skyblock:goal max 18
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/tin_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/raw_tin=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/lead_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/raw_lead=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/fluorite_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/fluorite_gem=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/uranium_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/raw_uranium=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_osmium=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_tin=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_lead=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_uranium=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ultimate_control_circuit=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_fluorite=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_steel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/fluix_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/64k_crafting_storage=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/machine_core=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/machine_core=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Craft Core of Machines","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/64k_crafting_storage=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 64k Crafting Storage","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/fluix_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Fluix Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_steel=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Block of Steel","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_fluorite=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Block of Fluorite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/ultimate_control_circuit=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Ultimate Control Circuit","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_uranium=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Block of Uranium","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_lead=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Block of Lead","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_tin=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Block of Tin","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_osmium=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Get 1 Block of Osmium","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/raw_uranium=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Grow the Uranium Tree for Raw Uranium","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/uranium_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Craft Uranium Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/fluorite_gem=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Grow the Fluorite Tree for Fluorite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/fluorite_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Craft Fluorite Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/raw_lead=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Grow the Lead Tree for Raw Lead","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/lead_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Craft Lead Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/raw_tin=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Grow the Tin Tree for Raw Tin","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/tin_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Machines: ","color":"yellow"},{"text":"Craft Tin Sapling","color":"white"}]
