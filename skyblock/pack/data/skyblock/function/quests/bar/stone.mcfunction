bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/stone_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/cobblestone=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/cobblestone=true}] run bossbar set skyblock:goal name ["",{"text":"Stone from leaves: ","color":"yellow"},{"text":"Grow the Stone Tree for Cobblestone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/stone_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Stone from leaves: ","color":"yellow"},{"text":"Craft Stone Sapling","color":"white"}]
