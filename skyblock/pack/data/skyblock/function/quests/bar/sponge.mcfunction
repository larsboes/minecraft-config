bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/honeycomb=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/sponge_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/sponge=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/sponge=true}] run bossbar set skyblock:goal name ["",{"text":"Soak it up: ","color":"yellow"},{"text":"Grow the Sponge Tree for Sponge","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/sponge_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Soak it up: ","color":"yellow"},{"text":"Craft Sponge Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/honeycomb=true}] run bossbar set skyblock:goal name ["",{"text":"Soak it up: ","color":"yellow"},{"text":"Get 8 Honeycomb","color":"white"}]
