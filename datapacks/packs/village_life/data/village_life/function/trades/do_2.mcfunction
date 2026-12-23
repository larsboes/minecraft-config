function village_life:village/refresh
execute if score #level vl matches ..0 run return run tellraw @s {"text":"Unlocks at village level 1.","color":"red"}
execute store result score #have vl run clear @s minecraft:cobblestone 0
execute if score #have vl matches ..23 run return run tellraw @s {"text":"Need 24 Cobblestone.","color":"red"}
clear @s minecraft:cobblestone 24
give @s minecraft:sand 12
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 24 Cobblestone for 12 Sand.","color":"green"}
function village_life:trades/open
