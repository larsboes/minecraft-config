function village_life:village/refresh
execute if score #days vl matches ..0 run return run function village_life:panel/open
execute if score #workers vl matches 0 run tellraw @s {"text":"Nobody here has a job yet. Put workstations near the beds.","color":"gray"}
scoreboard players set #working vl 0
execute if score #level vl matches 1 run scoreboard players set #per vl 1
execute if score #level vl matches 2 run scoreboard players set #per vl 1
execute if score #level vl matches 3 run scoreboard players set #per vl 2
execute if score #level vl matches 4 run scoreboard players set #per vl 3
execute if score #level vl matches 5 run scoreboard players set #per vl 4
execute if score #level vl matches 6 run scoreboard players set #per vl 5
scoreboard players operation #n vl = #c_farmer vl
execute if score #l0 vl matches 1.. run scoreboard players remove #l0 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 matches 1.. run scoreboard players operation #n vl < #l0 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b0 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/farmer
scoreboard players operation #n vl = #c_fisherman vl
execute if score #l1 vl matches 1.. run scoreboard players remove #l1 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 matches 1.. run scoreboard players operation #n vl < #l1 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b1 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/fisherman
scoreboard players operation #n vl = #c_shepherd vl
execute if score #l2 vl matches 1.. run scoreboard players remove #l2 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 matches 1.. run scoreboard players operation #n vl < #l2 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b2 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/shepherd
scoreboard players operation #n vl = #c_butcher vl
execute if score #l3 vl matches 1.. run scoreboard players remove #l3 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 matches 1.. run scoreboard players operation #n vl < #l3 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b3 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/butcher
scoreboard players operation #n vl = #c_leatherworker vl
execute if score #l4 vl matches 1.. run scoreboard players remove #l4 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 matches 1.. run scoreboard players operation #n vl < #l4 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b4 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/leatherworker
scoreboard players operation #n vl = #c_toolsmith vl
execute if score #l5 vl matches 1.. run scoreboard players remove #l5 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 matches 1.. run scoreboard players operation #n vl < #l5 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b5 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/toolsmith
scoreboard players operation #n vl = #c_armorer vl
execute if score #l6 vl matches 1.. run scoreboard players remove #l6 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 matches 1.. run scoreboard players operation #n vl < #l6 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b6 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/armorer
scoreboard players operation #n vl = #c_weaponsmith vl
execute if score #l7 vl matches 1.. run scoreboard players remove #l7 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 matches 1.. run scoreboard players operation #n vl < #l7 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b7 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/weaponsmith
scoreboard players operation #n vl = #c_fletcher vl
execute if score #l8 vl matches 1.. run scoreboard players remove #l8 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 matches 1.. run scoreboard players operation #n vl < #l8 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b8 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/fletcher
scoreboard players operation #n vl = #c_cleric vl
execute if score #l9 vl matches 1.. run scoreboard players remove #l9 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 matches 1.. run scoreboard players operation #n vl < #l9 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b9 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/cleric
scoreboard players operation #n vl = #c_librarian vl
execute if score #l10 vl matches 1.. run scoreboard players remove #l10 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 matches 1.. run scoreboard players operation #n vl < #l10 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b10 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/librarian
scoreboard players operation #n vl = #c_cartographer vl
execute if score #l11 vl matches 1.. run scoreboard players remove #l11 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 matches 1.. run scoreboard players operation #n vl < #l11 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b11 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/cartographer
scoreboard players operation #n vl = #c_mason vl
execute if score #l12 vl matches 1.. run scoreboard players remove #l12 vl 1
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 matches 1.. run scoreboard players operation #n vl < #l12 vl
scoreboard players operation #working vl += #n vl
scoreboard players operation #rate vl = #per vl
scoreboard players operation #rate vl += #b12 vl
scoreboard players operation #n vl *= #days vl
scoreboard players operation #n vl *= #rate vl
execute if score #n vl matches 96.. run scoreboard players set #n vl 96
execute if score #n vl matches 1.. run function village_life:work/mason
function village_life:store/reset_route
execute if score #working vl matches 0 if score #workers vl matches 1.. run tellraw @s {"text":"All workers are above their job limits. No days spent.","color":"gold"}
execute if score #working vl matches 0 run return run function village_life:panel/open
execute if score #workers vl matches 1.. run tellraw @s ["",{"text":"Your villagers bring ","color":"green"},{"score":{"name":"#days","objective":"vl"},"color":"yellow"},{"text":" day(s) of work.","color":"green"}]
execute if score #stored vl matches 1.. run tellraw @s ["",{"score":{"name":"#stored","objective":"vl"},"color":"yellow"},{"text":" stack(s) went into the storehouse.","color":"gray"}]
execute if score #stored vl matches 1.. if score #dropped vl matches 1.. run tellraw @s ["",{"text":"The storehouse is full: ","color":"gold"},{"score":{"name":"#dropped","objective":"vl"},"color":"yellow"},{"text":" stack(s) dropped at your feet.","color":"gold"}]
execute if score #workers vl matches 1.. at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:village/cheer with storage village_life:arg
playsound minecraft:entity.villager.yes master @s ~ ~ ~ 1 1
scoreboard players operation #day vl = #today vl
scoreboard players set #days vl 0
function village_life:save
function village_life:panel/open
