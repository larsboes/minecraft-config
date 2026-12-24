execute store result score #t0 vl run clear @s minecraft:wheat 0
execute if score @s sack.wheat matches 1.. run scoreboard players operation #t0 vl += @s sack.wheat
