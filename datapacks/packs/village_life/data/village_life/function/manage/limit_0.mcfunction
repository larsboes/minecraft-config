tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 = #c_farmer vl
execute if score #l0 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 1
execute if score #act vl matches 100 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 0
execute if score #act vl matches 101 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 1
execute if score #act vl matches 102 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 1
execute if score #act vl matches 103 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 1
