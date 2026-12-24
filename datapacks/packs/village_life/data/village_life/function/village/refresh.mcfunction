execute as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s unless score @s vl.style matches 0.. run function village_life:style/detect
execute as @e[type=minecraft:marker,tag=vl.here,limit=1] unless score @s vl.golem matches 0.. run scoreboard players set @s vl.golem 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_active 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_day 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_x 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_y 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_z 0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_mask 0
function village_life:load_state
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] as @e[type=minecraft:villager,distance=..128] at @s run function village_life:buried
scoreboard players operation #before vl = #radius vl
function village_life:village/reach
execute if score #radius vl > #before vl if score #founding vl matches 0 run tellraw @s [{"text":"The village has grown: it now reaches ","color":"green"},{"score":{"name":"#radius","objective":"vl"},"color":"yellow"},{"text":" blocks around the bell.","color":"green"}]
execute store result storage village_life:arg r int 1 run scoreboard players get #radius vl
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:village/count with storage village_life:arg
scoreboard players operation #days vl = #today vl
scoreboard players operation #days vl -= #day vl
execute if score #level vl matches 1 if score #days vl matches 2.. run scoreboard players set #days vl 2
execute if score #level vl matches 2 if score #days vl matches 4.. run scoreboard players set #days vl 4
execute if score #level vl matches 3 if score #days vl matches 5.. run scoreboard players set #days vl 5
execute if score #level vl matches 4 if score #days vl matches 7.. run scoreboard players set #days vl 7
execute if score #level vl matches 5 if score #days vl matches 10.. run scoreboard players set #days vl 10
execute if score #level vl matches 6 if score #days vl matches 14.. run scoreboard players set #days vl 14
execute if score #req vl matches 0 run function village_life:request/roll
function village_life:level/update
execute if score #level vl matches 3.. at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:trader
execute if score #level vl matches 2.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:perk/golem with storage village_life:arg
function village_life:manage/settings
function village_life:manage/snapshot
function village_life:store/find
function village_life:save
scoreboard players remove #name vl 1
execute store result storage village_life:arg i int 1 run scoreboard players get #name vl
scoreboard players add #name vl 1
function village_life:name/get with storage village_life:arg
function village_life:sign/update
