bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/sand=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/clay_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/clay_ball=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/brick=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/dirt_pot=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/dirt_pot=true}] run bossbar set skyblock:goal name ["",{"text":"Trees in pots: ","color":"yellow"},{"text":"Craft any Tree Pot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/brick=true}] run bossbar set skyblock:goal name ["",{"text":"Trees in pots: ","color":"yellow"},{"text":"Smelt 5 Brick","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/clay_ball=true}] run bossbar set skyblock:goal name ["",{"text":"Trees in pots: ","color":"yellow"},{"text":"Grow the Clay Tree for Clay Ball","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/clay_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Trees in pots: ","color":"yellow"},{"text":"Craft Clay Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/sand=true}] run bossbar set skyblock:goal name ["",{"text":"Trees in pots: ","color":"yellow"},{"text":"Get 8 Sand","color":"white"}]
