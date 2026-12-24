tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 = #c_cleric vl
execute if score #l9 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 1
execute if score #act vl matches 190 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 0
execute if score #act vl matches 191 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 1
execute if score #act vl matches 192 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 1
execute if score #act vl matches 193 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 1
