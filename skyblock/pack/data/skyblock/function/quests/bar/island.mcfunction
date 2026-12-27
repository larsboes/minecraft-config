bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/bone_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bone_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/hay_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/meadow_island=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/meadow_island=true}] run bossbar set skyblock:goal name ["",{"text":"New neighbours: ","color":"yellow"},{"text":"Craft Meadow Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/hay_block=true}] run bossbar set skyblock:goal name ["",{"text":"New neighbours: ","color":"yellow"},{"text":"Craft Hay Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bone_block=true}] run bossbar set skyblock:goal name ["",{"text":"New neighbours: ","color":"yellow"},{"text":"Craft 4 Bone Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bone=true}] run bossbar set skyblock:goal name ["",{"text":"New neighbours: ","color":"yellow"},{"text":"Grow the Bone Tree for Bone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/bone_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"New neighbours: ","color":"yellow"},{"text":"Craft Bone Sapling","color":"white"}]
