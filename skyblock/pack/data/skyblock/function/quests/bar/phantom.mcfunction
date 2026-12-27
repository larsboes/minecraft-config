bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/phantom_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/phantom_membrane=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/phantom_membrane=true}] run bossbar set skyblock:goal name ["",{"text":"Sleepless leaves: ","color":"yellow"},{"text":"Grow the Phantom Tree for Phantom Membrane","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/phantom_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Sleepless leaves: ","color":"yellow"},{"text":"Craft Phantom Sapling","color":"white"}]
