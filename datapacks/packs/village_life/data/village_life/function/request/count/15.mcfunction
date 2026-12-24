execute store result score #have vl run clear @s minecraft:moss_block 0
execute if score @s sack.moss_block matches 1.. run scoreboard players operation #stock vl += @s sack.moss_block
