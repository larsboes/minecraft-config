bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/electrolytic_core=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/electrolytic_separator=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/advanced_control_circuit=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/purification_chamber=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/clump_iron=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/clump_iron=true}] run bossbar set skyblock:goal name ["",{"text":"Twice the metal: ","color":"yellow"},{"text":"Purify any raw metal to clumps","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/purification_chamber=true}] run bossbar set skyblock:goal name ["",{"text":"Twice the metal: ","color":"yellow"},{"text":"Craft Purification Chamber","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/advanced_control_circuit=true}] run bossbar set skyblock:goal name ["",{"text":"Twice the metal: ","color":"yellow"},{"text":"Craft 2 Advanced Control Circuit","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/electrolytic_separator=true}] run bossbar set skyblock:goal name ["",{"text":"Twice the metal: ","color":"yellow"},{"text":"Craft Electrolytic Separator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/electrolytic_core=true}] run bossbar set skyblock:goal name ["",{"text":"Twice the metal: ","color":"yellow"},{"text":"Craft Electrolytic Core","color":"white"}]
