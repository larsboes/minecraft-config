execute unless entity @s[type=minecraft:marker,tag=vl.village,tag=vl.managed,scores={vl.radius=1..128}] run return 0
execute store result storage village_life:jobs r int 1 run scoreboard players get @s vl.radius
tag @s add vl.j_owner
function village_life:jobs/pass with storage village_life:jobs
tag @s remove vl.j_owner
