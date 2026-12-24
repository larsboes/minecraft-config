tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 = #c_armorer vl
execute if score #l6 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 1
execute if score #act vl matches 160 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 0
execute if score #act vl matches 161 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 1
execute if score #act vl matches 162 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 1
execute if score #act vl matches 163 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 1
