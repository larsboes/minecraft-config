bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/enriched_diamond=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/alloy_reinforced=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/dust_obsidian=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/dust_refined_obsidian=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/alloy_atomic=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/alloy_atomic=true}] run bossbar set skyblock:goal name ["",{"text":"Alloys of the future: ","color":"yellow"},{"text":"Make Atomic Alloy","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/dust_refined_obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"Alloys of the future: ","color":"yellow"},{"text":"Make Refined Obsidian Dust","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/dust_obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"Alloys of the future: ","color":"yellow"},{"text":"Crush Obsidian","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/alloy_reinforced=true}] run bossbar set skyblock:goal name ["",{"text":"Alloys of the future: ","color":"yellow"},{"text":"Make Reinforced Alloy","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/enriched_diamond=true}] run bossbar set skyblock:goal name ["",{"text":"Alloys of the future: ","color":"yellow"},{"text":"Make Enriched Diamond","color":"white"}]
