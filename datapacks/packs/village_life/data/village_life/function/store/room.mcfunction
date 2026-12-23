scoreboard players set #room vl 0
tag @e[type=minecraft:marker,tag=vl.store_open] remove vl.store_open
execute as @e[type=minecraft:marker,tag=vl.route] at @s if block ~ ~ ~ #village_life:storehouse run function village_life:store/check_one
execute if score #room vl matches 1 run return 0
execute if score #tosack vl matches 1 run return 0
execute unless score #store vl matches 1 run return 0
execute as @e[type=minecraft:marker,tag=vl.store] at @s if block ~ ~ ~ #village_life:storehouse run function village_life:store/check_one
execute if entity @e[type=minecraft:marker,tag=vl.store_open,limit=1] run scoreboard players set #room vl 1
