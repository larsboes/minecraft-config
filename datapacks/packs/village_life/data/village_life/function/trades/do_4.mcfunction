function village_life:village/refresh
execute if score #level vl matches ..1 run return run tellraw @s {"text":"Unlocks at village level 2.","color":"red"}
execute store result score #have vl run clear @s minecraft:iron_ingot 0
execute if score #have vl matches ..7 run return run tellraw @s {"text":"Need 8 Iron Ingots.","color":"red"}
clear @s minecraft:iron_ingot 8
give @s minecraft:emerald 4
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 8 Iron Ingots for 4 Emeralds.","color":"green"}
function village_life:trades/open
