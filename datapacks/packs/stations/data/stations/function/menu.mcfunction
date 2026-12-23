execute as @e[type=minecraft:marker,tag=stations.station] at @s run function stations:check
data modify storage stations:io paper set value 0
execute if score @s sack.paper matches 1.. store result storage stations:io paper int 1 run scoreboard players get @s sack.paper
data modify storage stations:io hopper set value 0
execute if score @s sack.hopper matches 1.. store result storage stations:io hopper int 1 run scoreboard players get @s sack.hopper
function stations:header with storage stations:io
execute unless data storage stations:book stops[0] run data modify storage stations:io menu.body append value {"type":"minecraft:plain_message","contents":"No stations yet. Place a named hopper by the track.","width":300}
data modify storage stations:io menu.actions append from storage stations:book stops[].button
function stations:show with storage stations:io
