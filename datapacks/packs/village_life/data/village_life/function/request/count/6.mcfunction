execute store result score #have vl run clear @s minecraft:cooked_cod 0
execute if score @s sack.cooked_cod matches 1.. run scoreboard players operation #stock vl += @s sack.cooked_cod
