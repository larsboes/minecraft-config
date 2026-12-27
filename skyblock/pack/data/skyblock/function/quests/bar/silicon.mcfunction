bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/silicon_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/silicon=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/silicon=true}] run bossbar set skyblock:goal name ["",{"text":"Chips from a tree: ","color":"yellow"},{"text":"Grow the Silicon Tree for Silicon","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/silicon_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Chips from a tree: ","color":"yellow"},{"text":"Craft Silicon Sapling","color":"white"}]
