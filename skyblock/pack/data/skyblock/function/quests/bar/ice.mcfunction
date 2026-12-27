bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/glass=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/ice_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/ice=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/packed_ice=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/packed_ice=true}] run bossbar set skyblock:goal name ["",{"text":"Cold feet: ","color":"yellow"},{"text":"Craft Packed Ice","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/ice=true}] run bossbar set skyblock:goal name ["",{"text":"Cold feet: ","color":"yellow"},{"text":"Grow the Ice Tree for Ice","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/ice_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Cold feet: ","color":"yellow"},{"text":"Craft Ice Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/glass=true}] run bossbar set skyblock:goal name ["",{"text":"Cold feet: ","color":"yellow"},{"text":"Smelt 8 Glass","color":"white"}]
