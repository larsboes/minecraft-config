execute store result score #t1 vl run clear @s minecraft:cobblestone 0
execute if score @s sack.cobblestone matches 1.. run scoreboard players operation #t1 vl += @s sack.cobblestone
