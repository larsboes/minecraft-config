# generated from sacks.manifest.ts - do not edit
execute store result storage sacks:tmp gp.pid int 1 run scoreboard players get @s sack.pid
execute store result storage sacks:tmp gp.i int 1 run scoreboard players get #gidx sacks.calc
function sacks:gear/take_at with storage sacks:tmp gp
function sacks:view/gear
