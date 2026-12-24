function village_life:store/reset_route
execute if score #r7 vl matches 1 store result storage village_life:arg route.x int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r7x
execute if score #r7 vl matches 1 store result storage village_life:arg route.y int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r7y
execute if score #r7 vl matches 1 store result storage village_life:arg route.z int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r7z
execute if score #r7 vl matches 1 run function village_life:store/route with storage village_life:arg route
scoreboard players set #tosack vl 0
execute if score @s sack.cap matches 1.. unless score @s vl.to_sack matches 1 run scoreboard players set #tosack vl 1
execute if score #level vl matches 1 if score #f7 vl matches 10.. run scoreboard players set #f7 vl 0
execute if score #level vl matches 2 if score #f7 vl matches 10.. run scoreboard players set #f7 vl 0
execute if score #level vl matches 3 if score #f7 vl matches 10.. run scoreboard players set #f7 vl 0
execute if score #level vl matches 4 if score #f7 vl matches 10.. run scoreboard players set #f7 vl 0
execute if score #level vl matches 5 if score #f7 vl matches 11.. run scoreboard players set #f7 vl 0
execute if score #level vl matches 6 if score #f7 vl matches 11.. run scoreboard players set #f7 vl 0
execute store result storage village_life:arg tier int 1 run scoreboard players get #level vl
execute store result storage village_life:arg focus int 1 run scoreboard players get #f7 vl
data modify storage village_life:arg job set value "weaponsmith"
function village_life:work/roll with storage village_life:arg
