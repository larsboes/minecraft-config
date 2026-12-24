$execute unless data entity @s Brain.memories."minecraft:$(memory)".value.pos[2] run return 0
$data modify storage village_life:jobs site set from entity @s Brain.memories."minecraft:$(memory)".value
$data modify storage village_life:jobs site.action set value "$(action)"
data modify storage village_life:jobs site.r set from storage village_life:jobs r
execute store result storage village_life:jobs site.x int 1 run data get storage village_life:jobs site.pos[0]
execute store result storage village_life:jobs site.y int 1 run data get storage village_life:jobs site.pos[1]
execute store result storage village_life:jobs site.z int 1 run data get storage village_life:jobs site.pos[2]
function village_life:jobs/at_site with storage village_life:jobs site
