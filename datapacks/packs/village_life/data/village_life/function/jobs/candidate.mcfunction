$scoreboard players set #job_coord vl $(x)
execute store result storage village_life:jobs site.x int 1 run scoreboard players operation #job_coord vl += #job_x vl
$scoreboard players set #job_coord vl $(y)
execute store result storage village_life:jobs site.y int 1 run scoreboard players operation #job_coord vl += #job_y vl
$scoreboard players set #job_coord vl $(z)
execute store result storage village_life:jobs site.z int 1 run scoreboard players operation #job_coord vl += #job_z vl
function village_life:jobs/offer with storage village_life:jobs site
