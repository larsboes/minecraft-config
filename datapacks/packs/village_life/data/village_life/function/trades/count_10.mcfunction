execute store result score #t10 vl run clear @s minecraft:emerald 0
execute if score @s sack.emerald matches 1.. run scoreboard players operation #t10 vl += @s sack.emerald
