$execute at @e[type=minecraft:marker,tag=vl.here,limit=1] as @e[type=minecraft:marker,tag=vl.shared,distance=..$(r)] at @s if block ~ ~ ~ #village_life:storehouse run function village_life:store/mark
