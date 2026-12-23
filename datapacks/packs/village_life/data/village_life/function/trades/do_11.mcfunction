function village_life:village/refresh
execute if score #level vl matches ..4 run return run tellraw @s {"text":"Unlocks at village level 5.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..11 run return run tellraw @s {"text":"Need 12 Emeralds.","color":"red"}
clear @s minecraft:emerald 12
give @s minecraft:blaze_rod 2
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 12 Emeralds for 2 Blaze Rods.","color":"green"}
function village_life:trades/open
