bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/sulfur_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/dust_sulfur=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/dust_sulfur=true}] run bossbar set skyblock:goal name ["",{"text":"A strange smell: ","color":"yellow"},{"text":"Grow the Sulfur Tree for Dust Sulfur","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/sulfur_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"A strange smell: ","color":"yellow"},{"text":"Craft Sulfur Sapling","color":"white"}]
