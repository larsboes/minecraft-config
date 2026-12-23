function village_life:village/refresh
execute if score #level vl matches ..0 run return run tellraw @s {"text":"Unlocks at village level 1.","color":"red"}
execute store result score #have vl run clear @s minecraft:oak_log 0
execute if score #have vl matches ..15 run return run tellraw @s {"text":"Need 16 Oak Logs.","color":"red"}
clear @s minecraft:oak_log 16
give @s minecraft:charcoal 16
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 16 Oak Logs for 16 Charcoal.","color":"green"}
function village_life:trades/open
