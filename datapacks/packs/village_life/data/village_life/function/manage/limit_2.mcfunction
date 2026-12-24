tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 = #c_shepherd vl
execute if score #l2 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 1
execute if score #act vl matches 120 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 0
execute if score #act vl matches 121 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 1
execute if score #act vl matches 122 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 1
execute if score #act vl matches 123 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 1
