tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 = #c_butcher vl
execute if score #l3 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 1
execute if score #act vl matches 130 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 0
execute if score #act vl matches 131 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 1
execute if score #act vl matches 132 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 1
execute if score #act vl matches 133 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 1
