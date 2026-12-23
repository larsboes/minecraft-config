kill @e[type=minecraft:block_display,tag=vl.bld_ghost]
scoreboard players set @s vl.bld_active 0
scoreboard players set @s vl.bld_stage 0
scoreboard players add @a[distance=..48] vl.built 1
tellraw @a[distance=..48] {"text":"A village building is complete!","color":"green","bold":true}
particle minecraft:happy_villager ~ ~3 ~ 1.5 1 1.5 0.05 24
playsound minecraft:ui.toast.challenge_complete master @a[distance=..48] ~ ~ ~ 0.6 1.1
