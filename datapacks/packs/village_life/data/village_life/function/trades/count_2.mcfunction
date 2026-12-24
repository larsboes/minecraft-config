execute store result score #t2 vl run clear @s minecraft:oak_log 0
execute if score @s sack.oak_log matches 1.. run scoreboard players operation #t2 vl += @s sack.oak_log
