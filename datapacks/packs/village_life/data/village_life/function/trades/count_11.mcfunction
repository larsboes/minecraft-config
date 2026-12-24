execute store result score #t11 vl run clear @s minecraft:emerald 0
execute if score @s sack.emerald matches 1.. run scoreboard players operation #t11 vl += @s sack.emerald
