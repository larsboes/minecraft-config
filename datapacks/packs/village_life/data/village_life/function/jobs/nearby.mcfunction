function village_life:jobs/page_0 with storage village_life:jobs origin
execute if score #job_seek vl matches 0 run return 0
execute if entity @e[type=minecraft:marker,tag=vl.j_owner,scores={vl.jpage=1}] run return 0
$function village_life:jobs/page_$(page) with storage village_life:jobs origin
