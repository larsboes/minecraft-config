tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 = #c_weaponsmith vl
execute if score #l7 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 1
execute if score #act vl matches 170 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 0
execute if score #act vl matches 171 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 1
execute if score #act vl matches 172 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 1
execute if score #act vl matches 173 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 1
