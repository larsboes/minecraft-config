scoreboard players set #job_found vl 0
tag @s add vl.j_viewer
execute as @e[type=minecraft:marker,tag=vl.village,tag=vl.here,limit=1] run function village_life:jobs/list_4
tag @s remove vl.j_viewer
execute if score #job_found vl matches 0 run tellraw @s {"text":"No Leatherworker workstations claimed here.","color":"gray"}
