bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/lead_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/raw_lead=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/uraninite_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/uraninite_raw=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/uraninite=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/uraninite=true}] run bossbar set skyblock:goal name ["",{"text":"Glowing fruit: ","color":"yellow"},{"text":"Smelt Uraninite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/uraninite_raw=true}] run bossbar set skyblock:goal name ["",{"text":"Glowing fruit: ","color":"yellow"},{"text":"Grow the Uraninite Tree for Raw Uraninite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/uraninite_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Glowing fruit: ","color":"yellow"},{"text":"Craft Uraninite Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/raw_lead=true}] run bossbar set skyblock:goal name ["",{"text":"Glowing fruit: ","color":"yellow"},{"text":"Grow the Lead Tree for Raw Lead","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/lead_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Glowing fruit: ","color":"yellow"},{"text":"Craft Lead Sapling","color":"white"}]
