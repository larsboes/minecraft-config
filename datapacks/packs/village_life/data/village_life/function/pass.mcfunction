schedule function village_life:pass 40t replace
function village_life:time
execute as @e[type=minecraft:marker,tag=vl.snooze] if score @s vl.day <= #today vl run kill @s
execute store result score #hour vl run time query day
execute as @e[type=minecraft:marker,tag=vl.village] at @s if entity @a[distance=..64] run function village_life:market/check
execute as @e[type=minecraft:marker,tag=vl.village,scores={vl.bld_active=1..,vl.bld_stage=0..3}] at @s if entity @a[distance=..64] run function village_life:build/tick
execute as @e[type=minecraft:marker,tag=vl.village,tag=vl.managed] at @s if entity @a[distance=..128] run function village_life:jobs/enforce
scoreboard players remove @e[type=minecraft:marker,tag=vl.proposal] vl.ttl 1
execute as @e[type=minecraft:marker,tag=vl.proposal,scores={vl.ttl=..0}] at @s run function village_life:proposal/snooze
execute as @e[type=minecraft:marker,tag=vl.proposal,scores={vl.kind=1..2}] at @s run particle minecraft:end_rod ~ ~2.5 ~ 0.7 1.2 0.7 0.01 6
scoreboard players remove @a[scores={vl.border=1..}] vl.border 1
execute unless entity @a[scores={vl.border=1..}] run kill @e[type=minecraft:block_display,tag=vl.pillar]
execute as @a[gamemode=!spectator] at @s run function village_life:detect/check
execute as @a[gamemode=!spectator] at @s run function village_life:perk/inside
