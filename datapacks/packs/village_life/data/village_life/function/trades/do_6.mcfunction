function village_life:village/refresh
execute if score #level vl matches ..1 run return run tellraw @s {"text":"Unlocks at village level 2.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..3 run return run tellraw @s {"text":"Need 4 Emeralds.","color":"red"}
clear @s minecraft:emerald 4
give @s minecraft:cactus 16
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 4 Emeralds for 16 Cactus.","color":"green"}
function village_life:trades/open
