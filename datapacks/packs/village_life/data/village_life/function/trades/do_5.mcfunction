function village_life:village/refresh
execute if score #level vl matches ..1 run return run tellraw @s {"text":"Unlocks at village level 2.","color":"red"}
execute store result score #have vl run clear @s minecraft:copper_ingot 0
execute if score #have vl matches ..11 run return run tellraw @s {"text":"Need 12 Copper Ingots.","color":"red"}
clear @s minecraft:copper_ingot 12
give @s minecraft:redstone 16
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 12 Copper Ingots for 16 Redstone.","color":"green"}
function village_life:trades/open
