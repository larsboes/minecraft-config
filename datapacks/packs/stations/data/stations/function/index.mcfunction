scoreboard players add #next stations.time 1
execute store result entity @s data.id int 1 run scoreboard players get #next stations.time
function stations:button with entity @s data
