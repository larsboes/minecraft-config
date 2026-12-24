execute store result score #have vl run clear @s minecraft:book 0
execute if score @s sack.book matches 1.. run scoreboard players operation #stock vl += @s sack.book
