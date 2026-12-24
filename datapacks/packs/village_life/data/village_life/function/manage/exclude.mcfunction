execute unless block ~ ~ ~ #village_life:storehouse run return run scoreboard players set #msg vl 5
kill @e[type=minecraft:marker,tag=vl.shared,distance=..0.1]
execute unless entity @e[type=minecraft:marker,tag=vl.private,distance=..0.1] run summon minecraft:marker ~ ~ ~ {Tags:["vl.private"]}
