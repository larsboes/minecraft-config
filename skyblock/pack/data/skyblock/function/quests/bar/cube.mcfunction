bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/sky_stone_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/sky_stone_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/diamond=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/mysterious_cube=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/logic_processor_press=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/logic_processor_press=true}] run bossbar set skyblock:goal name ["",{"text":"The missing meteorite: ","color":"yellow"},{"text":"Break the cube for the presses","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/mysterious_cube=true}] run bossbar set skyblock:goal name ["",{"text":"The missing meteorite: ","color":"yellow"},{"text":"Craft Mysterious Cube","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/diamond=true}] run bossbar set skyblock:goal name ["",{"text":"The missing meteorite: ","color":"yellow"},{"text":"Get 1 Diamond","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/sky_stone_block=true}] run bossbar set skyblock:goal name ["",{"text":"The missing meteorite: ","color":"yellow"},{"text":"Grow the Sky Stone Tree for Sky Stone Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/sky_stone_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"The missing meteorite: ","color":"yellow"},{"text":"Craft Sky Stone Sapling","color":"white"}]
