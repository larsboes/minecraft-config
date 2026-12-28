bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/bone_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/slime_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/leather=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/tnt=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/living_soil=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/obsidian=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/ender_eye=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/blaze_rod=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/sky_stone_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/life_core=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/life_core=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Craft Core of Life","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/sky_stone_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Sky Stone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/blaze_rod=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Blaze Rod","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/ender_eye=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Eye of Ender","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Obsidian","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/living_soil=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Living Pot Soil","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/tnt=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 TNT","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/leather=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Leather","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/slime_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Slime Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bone_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Life: ","color":"yellow"},{"text":"Get 1 Bone Block","color":"white"}]
