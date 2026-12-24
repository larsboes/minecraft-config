tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 = #c_toolsmith vl
execute if score #l5 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 1
execute if score #act vl matches 150 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 0
execute if score #act vl matches 151 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 1
execute if score #act vl matches 152 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 1
execute if score #act vl matches 153 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 1
