# generated from sacks.manifest.ts - do not edit
execute store result storage sacks:tmp lo.pid int 1 run scoreboard players get @s sack.pid
execute store result storage sacks:tmp lo.t int 1 run scoreboard players get #target sacks.calc
function sacks:loadout/begin with storage sacks:tmp lo
execute if score #same sacks.calc matches 1 run return run function sacks:view/loadouts
kill @e[type=minecraft:armor_stand,tag=sacks.loadout]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["sacks.loadout"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
data modify storage sacks:tmp cur set value []
function sacks:loadout/slot with storage sacks:tmp lo.s0
function sacks:loadout/slot with storage sacks:tmp lo.s1
function sacks:loadout/slot with storage sacks:tmp lo.s2
function sacks:loadout/slot with storage sacks:tmp lo.s3
function sacks:loadout/slot with storage sacks:tmp lo.s4
function sacks:loadout/slot with storage sacks:tmp lo.s5
function sacks:loadout/slot with storage sacks:tmp lo.s6
function sacks:loadout/slot with storage sacks:tmp lo.s7
function sacks:loadout/slot with storage sacks:tmp lo.s8
function sacks:loadout/finish with storage sacks:tmp lo
kill @e[type=minecraft:armor_stand,tag=sacks.loadout]
playsound minecraft:item.armor.equip_generic player @s ~ ~ ~ 0.8 1.2
function sacks:view/loadouts
