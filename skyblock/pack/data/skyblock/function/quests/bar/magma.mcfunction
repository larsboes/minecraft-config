bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/magma_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/magma_cream=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/magma_cream=true}] run bossbar set skyblock:goal name ["",{"text":"Hot jelly: ","color":"yellow"},{"text":"Grow the Magma Tree for Magma Cream","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/magma_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Hot jelly: ","color":"yellow"},{"text":"Craft Magma Sapling","color":"white"}]
