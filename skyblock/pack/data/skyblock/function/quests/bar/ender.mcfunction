bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/ender_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/ender_pearl=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/ender_pearl=true}] run bossbar set skyblock:goal name ["",{"text":"Pearls on branches: ","color":"yellow"},{"text":"Grow the Ender Tree for Ender Pearl","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/ender_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Pearls on branches: ","color":"yellow"},{"text":"Craft Ender Sapling","color":"white"}]
