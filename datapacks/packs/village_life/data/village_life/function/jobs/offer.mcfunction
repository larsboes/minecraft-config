$execute if entity @e[type=minecraft:villager,nbt={Brain:{memories:{"minecraft:job_site":{value:{pos:[I;$(x),$(y),$(z)]}}}}},limit=1] run return 0
$execute if entity @e[type=minecraft:villager,nbt={Brain:{memories:{"minecraft:potential_job_site":{value:{pos:[I;$(x),$(y),$(z)]}}}}},limit=1] run return 0
$data modify entity @s Brain.memories."minecraft:potential_job_site" set value {value:{dimension:"$(dimension)",pos:[I;$(x),$(y),$(z)]},ttl:1200L}
scoreboard players set #job_seek vl 0
