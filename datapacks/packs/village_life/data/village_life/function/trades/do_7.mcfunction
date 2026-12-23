function village_life:village/refresh
execute if score #level vl matches ..1 run return run tellraw @s {"text":"Unlocks at village level 2.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..5 run return run tellraw @s {"text":"Need 6 Emeralds.","color":"red"}
clear @s minecraft:emerald 6
give @s minecraft:moss_block 16
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 6 Emeralds for 16 Moss Blocks.","color":"green"}
function village_life:trades/open
