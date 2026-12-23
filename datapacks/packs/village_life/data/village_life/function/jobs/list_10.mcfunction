execute store result storage village_life:jobs r int 1 run scoreboard players get @s vl.radius
tag @s add vl.j_owner
function village_life:jobs/find_10 with storage village_life:jobs
tag @s remove vl.j_owner
