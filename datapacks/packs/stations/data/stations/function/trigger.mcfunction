scoreboard players operation #choice stations.time = @s tickets
scoreboard players set @s tickets 0
scoreboard players enable @s tickets
execute if score #choice stations.time matches 1 run return run function stations:menu
execute if score #choice stations.time matches 2 run return run function stations:new
execute store result storage stations:io choice.id int 1 run scoreboard players get #choice stations.time
function stations:choose with storage stations:io choice
