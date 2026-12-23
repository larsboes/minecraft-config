execute if score #job_seek vl matches 1 run return 0
execute unless entity @s[nbt={VillagerData:{profession:"minecraft:none"}}] run return 0
execute if data entity @s Brain.memories."minecraft:job_site" run return 0
execute if data entity @s Brain.memories."minecraft:potential_job_site" run return 0
tag @s add vl.j_seek
data modify storage village_life:jobs origin set from storage village_life:jobs site
scoreboard players set #job_seek vl 1
