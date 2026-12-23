function utility:travel/remember
$execute store success score #ok utility.travel in minecraft:overworld run spreadplayers $(x) $(z) 0 1 false @s
$execute if score #ok utility.travel matches 0 in minecraft:overworld run tp @s $(x) 320 $(z)
execute if score #ok utility.travel matches 0 run effect give @s minecraft:slow_falling 30 0 true
$tellraw @s [{"text":"Travelled to ","color":"gray"},{"text":"$(name)","color":"green"},{"text":". Back is in the Travel menu.","color":"gray"}]
