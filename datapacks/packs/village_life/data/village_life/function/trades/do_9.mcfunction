function village_life:village/refresh
execute if score #level vl matches ..2 run return run tellraw @s {"text":"Unlocks at village level 3.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..7 run return run tellraw @s {"text":"Need 8 Emeralds.","color":"red"}
clear @s minecraft:emerald 8
give @s minecraft:slime_ball 8
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 8 Emeralds for 8 Slime Balls.","color":"green"}
function village_life:trades/open
