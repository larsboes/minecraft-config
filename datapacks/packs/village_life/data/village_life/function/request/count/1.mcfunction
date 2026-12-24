execute store result score #have vl run clear @s minecraft:bread 0
execute if score @s sack.bread matches 1.. run scoreboard players operation #stock vl += @s sack.bread
