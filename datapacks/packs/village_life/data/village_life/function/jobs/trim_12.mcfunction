execute unless score #job_12 vl matches 1.. run return 0
function village_life:jobs/check {memory:"job_site",action:"release"}
execute if entity @s[nbt={VillagerData:{profession:"minecraft:none"}}] run scoreboard players remove #job_12 vl 1
