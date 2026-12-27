bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/ghast_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/ghast_tear=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/ghast_tear=true}] run bossbar set skyblock:goal name ["",{"text":"Tears of joy: ","color":"yellow"},{"text":"Grow the Ghast Tree for Ghast Tear","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/ghast_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Tears of joy: ","color":"yellow"},{"text":"Craft Ghast Sapling","color":"white"}]
