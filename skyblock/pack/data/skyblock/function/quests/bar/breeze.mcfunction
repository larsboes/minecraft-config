bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/packed_ice=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/breeze_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/breeze_rod=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/breeze_rod=true}] run bossbar set skyblock:goal name ["",{"text":"Fresh wind: ","color":"yellow"},{"text":"Grow the Breeze Tree for Breeze Rod","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/breeze_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Fresh wind: ","color":"yellow"},{"text":"Craft Breeze Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/packed_ice=true}] run bossbar set skyblock:goal name ["",{"text":"Fresh wind: ","color":"yellow"},{"text":"Craft 8 Packed Ice","color":"white"}]
