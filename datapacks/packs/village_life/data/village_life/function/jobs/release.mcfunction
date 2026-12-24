data remove entity @s Brain.memories."minecraft:job_site"
execute if data entity @s Brain.memories."minecraft:job_site" run return 0
data modify entity @s VillagerData.profession set value "minecraft:none"
function village_life:jobs/queue
