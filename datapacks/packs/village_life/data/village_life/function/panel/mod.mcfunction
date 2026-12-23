data modify storage village_life:arg ui set value {}
data modify storage village_life:arg ui.name set from storage village_life:arg name
execute store result storage village_life:arg ui.level int 1 run scoreboard players get #level vl
execute store result storage village_life:arg ui.villagers int 1 run scoreboard players get #villagers vl
execute store result storage village_life:arg ui.workers int 1 run scoreboard players get #workers vl
execute store result storage village_life:arg ui.homeless int 1 run scoreboard players get #homeless vl
execute store result storage village_life:arg ui.r int 1 run scoreboard players get #radius vl
execute store result storage village_life:arg ui.days int 1 run scoreboard players get #days vl
execute store result storage village_life:arg ui.req int 1 run scoreboard players get #req vl
execute store result storage village_life:arg ui.have int 1 run scoreboard players get #have vl
execute store result storage village_life:arg ui.done int 1 run scoreboard players get #done vl
execute store result storage village_life:arg ui.g int 1 run scoreboard players get #guards vl
execute store result storage village_life:arg ui.st int 1 run scoreboard players get #store vl
execute store result storage village_life:arg ui.su int 1 run scoreboard players get #used vl
execute store result storage village_life:arg ui.cs int 1 run scoreboard players get #stored vl
execute store result storage village_life:arg ui.cd int 1 run scoreboard players get #dropped vl
scoreboard players operation #trd vl = #today vl
scoreboard players operation #trd vl -= #trader vl
execute store result storage village_life:arg ui.tr int 1 run scoreboard players get #trd vl
execute store result storage village_life:arg ui.x int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[0]
execute store result storage village_life:arg ui.y int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[1]
execute store result storage village_life:arg ui.z int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[2]
execute store result storage village_life:arg ui.c.farmer int 1 run scoreboard players get #c_farmer vl
execute store result storage village_life:arg ui.c.fisherman int 1 run scoreboard players get #c_fisherman vl
execute store result storage village_life:arg ui.c.shepherd int 1 run scoreboard players get #c_shepherd vl
execute store result storage village_life:arg ui.c.butcher int 1 run scoreboard players get #c_butcher vl
execute store result storage village_life:arg ui.c.leatherworker int 1 run scoreboard players get #c_leatherworker vl
execute store result storage village_life:arg ui.c.toolsmith int 1 run scoreboard players get #c_toolsmith vl
execute store result storage village_life:arg ui.c.armorer int 1 run scoreboard players get #c_armorer vl
execute store result storage village_life:arg ui.c.weaponsmith int 1 run scoreboard players get #c_weaponsmith vl
execute store result storage village_life:arg ui.c.fletcher int 1 run scoreboard players get #c_fletcher vl
execute store result storage village_life:arg ui.c.cleric int 1 run scoreboard players get #c_cleric vl
execute store result storage village_life:arg ui.c.librarian int 1 run scoreboard players get #c_librarian vl
execute store result storage village_life:arg ui.c.cartographer int 1 run scoreboard players get #c_cartographer vl
execute store result storage village_life:arg ui.c.mason int 1 run scoreboard players get #c_mason vl
execute store result storage village_life:arg pid int 1 run scoreboard players get @s vl.pid
function village_life:ui/put with storage village_life:arg
scoreboard players set @s vl.uiopen 1
