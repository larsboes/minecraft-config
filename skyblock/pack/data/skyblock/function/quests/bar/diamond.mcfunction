bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/lapis_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/diamond_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/diamond=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/diamond=true}] run bossbar set skyblock:goal name ["",{"text":"Diamonds on trees: ","color":"yellow"},{"text":"Grow the Diamond Tree for Diamond","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/diamond_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Diamonds on trees: ","color":"yellow"},{"text":"Craft Diamond Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/lapis_block=true}] run bossbar set skyblock:goal name ["",{"text":"Diamonds on trees: ","color":"yellow"},{"text":"Craft 8 Block of Lapis Lazuli","color":"white"}]
