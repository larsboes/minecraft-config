execute store result score #px vl run data get entity @s Pos[0]
execute store result score #pz vl run data get entity @s Pos[2]
execute store result score #dx vl run data get entity @e[type=minecraft:marker,tag=vl.mine,limit=1] Pos[0]
execute store result score #dz vl run data get entity @e[type=minecraft:marker,tag=vl.mine,limit=1] Pos[2]
execute store result storage village_life:arg x int 1 run scoreboard players get #dx vl
execute store result storage village_life:arg y int 1 run data get entity @e[type=minecraft:marker,tag=vl.mine,limit=1] Pos[1]
execute store result storage village_life:arg z int 1 run scoreboard players get #dz vl
scoreboard players operation #dx vl -= #px vl
scoreboard players operation #dz vl -= #pz vl
scoreboard players operation #ax vl = #dx vl
execute if score #ax vl matches ..-1 run scoreboard players operation #ax vl *= #-1 vl
scoreboard players operation #az vl = #dz vl
execute if score #az vl matches ..-1 run scoreboard players operation #az vl *= #-1 vl
scoreboard players operation #dist vl = #ax vl
scoreboard players operation #dist vl > #az vl
execute store result storage village_life:arg dist int 1 run scoreboard players get #dist vl
scoreboard players operation #ax2 vl = #ax vl
scoreboard players operation #ax2 vl *= #2 vl
scoreboard players operation #az2 vl = #az vl
scoreboard players operation #az2 vl *= #2 vl
data modify storage village_life:arg dir set value ""
execute if score #az vl > #ax2 vl if score #dz vl matches ..-1 run data modify storage village_life:arg dir set value "north"
execute if score #az vl > #ax2 vl if score #dz vl matches 1.. run data modify storage village_life:arg dir set value "south"
execute if score #ax vl > #az2 vl if score #dx vl matches 1.. run data modify storage village_life:arg dir set value "east"
execute if score #ax vl > #az2 vl if score #dx vl matches ..-1 run data modify storage village_life:arg dir set value "west"
execute if data storage village_life:arg {dir:""} if score #dz vl matches ..-1 if score #dx vl matches 0.. run data modify storage village_life:arg dir set value "north-east"
execute if data storage village_life:arg {dir:""} if score #dz vl matches ..-1 if score #dx vl matches ..-1 run data modify storage village_life:arg dir set value "north-west"
execute if data storage village_life:arg {dir:""} if score #dz vl matches 0.. if score #dx vl matches 0.. run data modify storage village_life:arg dir set value "south-east"
execute if data storage village_life:arg {dir:""} if score #dz vl matches 0.. if score #dx vl matches ..-1 run data modify storage village_life:arg dir set value "south-west"
