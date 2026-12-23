execute unless score @s utility.back_set matches 1 run return run tellraw @s {"text":"No trip to go back from yet.","color":"red"}
execute store result storage utility:travel back.x double 0.001 run scoreboard players get @s utility.back_x
execute store result storage utility:travel back.y double 0.001 run scoreboard players get @s utility.back_y
execute store result storage utility:travel back.z double 0.001 run scoreboard players get @s utility.back_z
execute if score @s utility.back_dim matches 0 run data modify storage utility:travel back.dim set value "minecraft:overworld"
execute if score @s utility.back_dim matches 1 run data modify storage utility:travel back.dim set value "minecraft:the_nether"
execute if score @s utility.back_dim matches 2 run data modify storage utility:travel back.dim set value "minecraft:the_end"
function utility:travel/remember
function utility:travel/back_to with storage utility:travel back
tellraw @s {"text":"Back where you were.","color":"gray"}
