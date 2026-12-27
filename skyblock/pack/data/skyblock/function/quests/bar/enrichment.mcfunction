bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/alloy_infused=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/basic_control_circuit=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/steel_casing=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/enrichment_chamber=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/enrichment_chamber=true}] run bossbar set skyblock:goal name ["",{"text":"More from every leaf: ","color":"yellow"},{"text":"Craft Enrichment Chamber","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/steel_casing=true}] run bossbar set skyblock:goal name ["",{"text":"More from every leaf: ","color":"yellow"},{"text":"Craft Steel Casing","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/basic_control_circuit=true}] run bossbar set skyblock:goal name ["",{"text":"More from every leaf: ","color":"yellow"},{"text":"Make 2 Basic Control Circuit","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/alloy_infused=true}] run bossbar set skyblock:goal name ["",{"text":"More from every leaf: ","color":"yellow"},{"text":"Make 4 Infused Alloy","color":"white"}]
