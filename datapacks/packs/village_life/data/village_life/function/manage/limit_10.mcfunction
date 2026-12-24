tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 = #c_librarian vl
execute if score #l10 vl matches 0 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 1
execute if score #act vl matches 200 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 0
execute if score #act vl matches 201 run scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 1
execute if score #act vl matches 202 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 matches 2.. run scoreboard players remove @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 1
execute if score #act vl matches 203 if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 matches ..999 run scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 1
