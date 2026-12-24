execute store result score #t8 vl run clear @s minecraft:emerald 0
execute if score @s sack.emerald matches 1.. run scoreboard players operation #t8 vl += @s sack.emerald
