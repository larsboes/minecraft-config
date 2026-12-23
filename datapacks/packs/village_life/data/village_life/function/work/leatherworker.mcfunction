scoreboard players set #tosack vl 0
execute if score @s sack.cap matches 1.. unless score @s vl.to_sack matches 1 run scoreboard players set #tosack vl 1
execute if score #tosack vl matches 1 run loot spawn ~ ~ ~ loot village_life:work/leatherworker
execute if score #tosack vl matches 1 run scoreboard players add #dropped vl 1
execute if score #tosack vl matches 0 run function village_life:store/room
execute if score #tosack vl matches 0 if score #room vl matches 1 at @e[type=minecraft:marker,tag=vl.store_open,limit=1] run loot insert ~ ~ ~ loot village_life:work/leatherworker
execute if score #tosack vl matches 0 if score #room vl matches 1 run scoreboard players add #stored vl 1
execute if score #tosack vl matches 0 if score #room vl matches 0 run loot spawn ~ ~ ~ loot village_life:work/leatherworker
execute if score #tosack vl matches 0 if score #room vl matches 0 run scoreboard players add #dropped vl 1
scoreboard players remove #n vl 1
execute if score #n vl matches 1.. run function village_life:work/leatherworker
