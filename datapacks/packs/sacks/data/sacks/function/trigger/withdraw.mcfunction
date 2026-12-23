# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=!sacks.v2] run function sacks:player_init
execute unless score @s sack.pid matches 1.. store result score @s sack.pid run scoreboard players add #next sack.pid 1
function sacks:withdraw
scoreboard players set @s sack.withdraw 0
scoreboard players enable @s sack.withdraw
