tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 = #c_leatherworker vl
execute if score #l4 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 1
execute if score #act vl matches 140 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 0
execute if score #act vl matches 141 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 1
execute if score #act vl matches 142 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 1
execute if score #act vl matches 143 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 1
