bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/end_stone_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/end_stone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/end_stone_bricks=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/end_stone_bricks=true}] run bossbar set skyblock:goal name ["",{"text":"Pale garden: ","color":"yellow"},{"text":"Craft End Stone Bricks","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/end_stone=true}] run bossbar set skyblock:goal name ["",{"text":"Pale garden: ","color":"yellow"},{"text":"Grow the End Stone Tree for End Stone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/end_stone_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Pale garden: ","color":"yellow"},{"text":"Craft End Stone Sapling","color":"white"}]
