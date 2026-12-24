tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 = #c_mason vl
execute if score #l12 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 1
execute if score #act vl matches 220 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 0
execute if score #act vl matches 221 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 1
execute if score #act vl matches 222 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 1
execute if score #act vl matches 223 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 1
