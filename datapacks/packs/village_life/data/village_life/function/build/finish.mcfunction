scoreboard players add @s vl.bld_mask 0
execute if score @s vl.bld_active matches 1 run scoreboard players set #bit vl 1
execute if score @s vl.bld_active matches 2 run scoreboard players set #bit vl 2
execute if score @s vl.bld_active matches 3 run scoreboard players set #bit vl 4
execute if score @s vl.bld_active matches 4 run scoreboard players set #bit vl 8
execute if score @s vl.bld_active matches 5 run scoreboard players set #bit vl 16
execute if score @s vl.bld_active matches 6 run scoreboard players set #bit vl 32
execute if score @s vl.bld_active matches 7 run scoreboard players set #bit vl 64
execute if score @s vl.bld_active matches 8 run scoreboard players set #bit vl 128
scoreboard players operation #was vl = @s vl.bld_mask
scoreboard players operation #was vl /= #bit vl
scoreboard players operation #was vl %= #2 vl
execute if score #was vl matches 0 run scoreboard players operation @s vl.bld_mask += #bit vl
scoreboard players set @s vl.bld_active 0
scoreboard players set @s vl.bld_stage 0
scoreboard players add @a[distance=..48] vl.built 1
tellraw @a[distance=..48] {"text":"A village building is complete!","color":"green","bold":true}
particle minecraft:happy_villager ~ ~3 ~ 1.5 1 1.5 0.05 24
playsound minecraft:ui.toast.challenge_complete master @a[distance=..48] ~ ~ ~ 0.6 1.1
