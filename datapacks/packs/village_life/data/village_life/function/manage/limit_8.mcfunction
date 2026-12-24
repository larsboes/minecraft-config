tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 = #c_fletcher vl
execute if score #l8 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 1
execute if score #act vl matches 180 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 0
execute if score #act vl matches 181 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 1
execute if score #act vl matches 182 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 1
execute if score #act vl matches 183 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 1
