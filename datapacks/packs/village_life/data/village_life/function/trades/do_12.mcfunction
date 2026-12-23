function village_life:village/refresh
execute if score #level vl matches ..5 run return run tellraw @s {"text":"Unlocks at village level 6.","color":"red"}
execute store result score #have vl run clear @s minecraft:emerald 0
execute if score #have vl matches ..23 run return run tellraw @s {"text":"Need 24 Emeralds.","color":"red"}
clear @s minecraft:emerald 24
give @s minecraft:shulker_shell 1
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 24 Emeralds for 1 Shulker Shell.","color":"green"}
function village_life:trades/open
