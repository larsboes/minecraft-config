bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/shulker_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/shulker_shell=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/shulker_box=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/shulker_box=true}] run bossbar set skyblock:goal name ["",{"text":"The box that remembers: ","color":"yellow"},{"text":"Craft Shulker Box","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/shulker_shell=true}] run bossbar set skyblock:goal name ["",{"text":"The box that remembers: ","color":"yellow"},{"text":"Grow the Shulker Tree for Shulker Shell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/shulker_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"The box that remembers: ","color":"yellow"},{"text":"Craft Shulker Sapling","color":"white"}]
