execute store result score #have vl run clear @s minecraft:clay_ball 0
execute if score @s sack.clay_ball matches 1.. run scoreboard players operation #stock vl += @s sack.clay_ball
