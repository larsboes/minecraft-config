function village_life:village/refresh
execute if score #days vl matches ..0 run return run function village_life:panel/open
execute if score #workers vl matches 0 run tellraw @s {"text":"Nobody here has a job yet. Put workstations near the beds.","color":"gray"}
execute if score #level vl matches 1 run scoreboard players set #per vl 1
execute if score #level vl matches 2 run scoreboard players set #per vl 1
execute if score #level vl matches 3 run scoreboard players set #per vl 2
execute if score #level vl matches 4 run scoreboard players set #per vl 3
execute if score #level vl matches 5 run scoreboard players set #per vl 4
execute if score #level vl matches 6 run scoreboard players set #per vl 5
scoreboard players operation #n vl = #c_farmer vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/farmer
scoreboard players operation #n vl = #c_fisherman vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/fisherman
scoreboard players operation #n vl = #c_shepherd vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/shepherd
scoreboard players operation #n vl = #c_butcher vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/butcher
scoreboard players operation #n vl = #c_leatherworker vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/leatherworker
scoreboard players operation #n vl = #c_toolsmith vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/toolsmith
scoreboard players operation #n vl = #c_armorer vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/armorer
scoreboard players operation #n vl = #c_weaponsmith vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/weaponsmith
scoreboard players operation #n vl = #c_fletcher vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/fletcher
scoreboard players operation #n vl = #c_cleric vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/cleric
scoreboard players operation #n vl = #c_librarian vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/librarian
scoreboard players operation #n vl = #c_cartographer vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/cartographer
scoreboard players operation #n vl = #c_mason vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #per vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/mason
execute if score #workers vl matches 1.. run tellraw @s ["",{"text":"Your villagers bring ","color":"green"},{"score":{"name":"#days","objective":"vl"},"color":"yellow"},{"text":" day(s) of work.","color":"green"}]
execute if score #stored vl matches 1.. run tellraw @s ["",{"score":{"name":"#stored","objective":"vl"},"color":"yellow"},{"text":" stack(s) went into the storehouse.","color":"gray"}]
execute if score #stored vl matches 1.. if score #dropped vl matches 1.. run tellraw @s ["",{"text":"The storehouse is full: ","color":"gold"},{"score":{"name":"#dropped","objective":"vl"},"color":"yellow"},{"text":" stack(s) dropped at your feet.","color":"gold"}]
execute if score #workers vl matches 1.. at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:village/cheer with storage village_life:arg
playsound minecraft:entity.villager.yes master @s ~ ~ ~ 1 1
scoreboard players operation #day vl = #today vl
scoreboard players set #days vl 0
function village_life:save
function village_life:panel/open
