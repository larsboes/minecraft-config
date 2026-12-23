execute unless block ~ ~ ~ #village_life:storehouse run return run scoreboard players set #msg vl 5
execute if entity @e[type=minecraft:marker,tag=vl.private,distance=..0.1] run return run scoreboard players set #msg vl 5
execute summon minecraft:marker run function village_life:manage/coordinates_10
