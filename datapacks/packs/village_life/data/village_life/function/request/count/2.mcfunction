execute store result score #have vl run clear @s minecraft:torch 0
execute if score @s sack.torch matches 1.. run scoreboard players operation #stock vl += @s sack.torch
