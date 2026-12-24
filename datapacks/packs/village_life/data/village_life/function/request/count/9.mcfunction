execute store result score #have vl run clear @s minecraft:hay_block 0
execute if score @s sack.hay_block matches 1.. run scoreboard players operation #stock vl += @s sack.hay_block
