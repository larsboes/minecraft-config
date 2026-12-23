tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 = #c_cartographer vl
execute if score #l11 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 1
execute if score #act vl matches 210 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 0
execute if score #act vl matches 211 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 1
execute if score #act vl matches 212 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 1
execute if score #act vl matches 213 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 1
