execute store result score #have vl run clear @s minecraft:bamboo 0
execute if score @s sack.bamboo matches 1.. run scoreboard players operation #stock vl += @s sack.bamboo
