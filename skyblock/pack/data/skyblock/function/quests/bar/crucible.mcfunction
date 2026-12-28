bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/brick=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/crucible=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/crucible=true}] run bossbar set skyblock:goal name ["",{"text":"Stone soup: ","color":"yellow"},{"text":"Craft Crucible","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/brick=true}] run bossbar set skyblock:goal name ["",{"text":"Stone soup: ","color":"yellow"},{"text":"Smelt 7 Brick","color":"white"}]
