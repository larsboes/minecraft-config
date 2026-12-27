bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/feather_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/feather=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/feather=true}] run bossbar set skyblock:goal name ["",{"text":"Birds of a branch: ","color":"yellow"},{"text":"Grow the Feather Tree for Feather","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/feather_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Birds of a branch: ","color":"yellow"},{"text":"Craft Feather Sapling","color":"white"}]
