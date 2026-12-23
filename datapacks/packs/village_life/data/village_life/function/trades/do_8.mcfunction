function village_life:village/refresh
execute if score #level vl matches ..2 run return run tellraw @s {"text":"Unlocks at village level 3.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..3 run return run tellraw @s {"text":"Need 4 Emeralds.","color":"red"}
clear @s minecraft:emerald 4
give @s minecraft:bamboo 32
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 4 Emeralds for 32 Bamboo.","color":"green"}
function village_life:trades/open
