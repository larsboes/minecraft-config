function village_life:village/refresh
execute if score #level vl matches ..3 run return run tellraw @s {"text":"Unlocks at village level 4.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..7 run return run tellraw @s {"text":"Need 8 Emeralds.","color":"red"}
clear @s minecraft:emerald 8
give @s minecraft:ender_pearl 4
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 8 Emeralds for 4 Ender Pearls.","color":"green"}
function village_life:trades/open
