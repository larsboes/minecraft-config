execute store result score #have vl run clear @s minecraft:sand 0
execute if score @s sack.sand matches 1.. run scoreboard players operation #stock vl += @s sack.sand
