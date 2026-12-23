tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 = #c_fisherman vl
execute if score #l1 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 1
execute if score #act vl matches 110 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 0
execute if score #act vl matches 111 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 1
execute if score #act vl matches 112 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 1
execute if score #act vl matches 113 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 1
