scoreboard players operation #gap vl = #today vl
scoreboard players operation #gap vl -= #reqday vl
execute if score #gap vl matches ..0 run return 0
execute store result score #req vl run random value 1..18
playsound minecraft:entity.villager.ambient master @s ~ ~ ~ 1 1
