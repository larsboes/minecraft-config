execute store result score #t3 vl run clear @s minecraft:iron_ingot 0
execute if score @s sack.iron_ingot matches 1.. run scoreboard players operation #t3 vl += @s sack.iron_ingot
