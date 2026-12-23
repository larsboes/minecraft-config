function village_life:village/refresh
execute if score #level vl matches ..0 run return run tellraw @s {"text":"Unlocks at village level 1.","color":"red"}
execute store result score #have vl run clear @s minecraft:wheat 0
execute if score #have vl matches ..15 run return run tellraw @s {"text":"Need 16 Wheat.","color":"red"}
clear @s minecraft:wheat 16
give @s minecraft:bone_meal 8
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s {"text":"Traded 16 Wheat for 8 Bone Meal.","color":"green"}
function village_life:trades/open
