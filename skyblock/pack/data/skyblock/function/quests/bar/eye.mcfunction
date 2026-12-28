bossbar set skyblock:goal max 6
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/flint=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/gunpowder_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/gunpowder=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/blaze_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/blaze_rod=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/ender_eye=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/ender_eye=true}] run bossbar set skyblock:goal name ["",{"text":"It blinks: ","color":"yellow"},{"text":"Craft Eye of Ender","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/blaze_rod=true}] run bossbar set skyblock:goal name ["",{"text":"It blinks: ","color":"yellow"},{"text":"Grow the Blaze Tree for Blaze Rod","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/blaze_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"It blinks: ","color":"yellow"},{"text":"Craft Blaze Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/gunpowder=true}] run bossbar set skyblock:goal name ["",{"text":"It blinks: ","color":"yellow"},{"text":"Grow the Gunpowder Tree for Gunpowder","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/gunpowder_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"It blinks: ","color":"yellow"},{"text":"Craft Gunpowder Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/flint=true}] run bossbar set skyblock:goal name ["",{"text":"It blinks: ","color":"yellow"},{"text":"Get 8 Flint","color":"white"}]
