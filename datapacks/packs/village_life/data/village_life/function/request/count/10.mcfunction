execute store result score #have vl run clear @s minecraft:glass_pane 0
execute if score @s sack.glass_pane matches 1.. run scoreboard players operation #stock vl += @s sack.glass_pane
