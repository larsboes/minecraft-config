execute store result score #have vl run clear @s minecraft:lantern 0
execute if score @s sack.lantern matches 1.. run scoreboard players operation #stock vl += @s sack.lantern
