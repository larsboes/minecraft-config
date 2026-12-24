execute store result score #have vl run clear @s minecraft:cactus 0
execute if score @s sack.cactus matches 1.. run scoreboard players operation #stock vl += @s sack.cactus
