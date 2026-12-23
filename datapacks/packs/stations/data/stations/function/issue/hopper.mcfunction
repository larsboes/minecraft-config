execute unless data storage stations:io name run return run tellraw @s {"text":"Missing station name. Open Tickets again.","color":"red"}
execute unless score @s sack.hopper matches 1.. run return run tellraw @s {"text":"You need 1 hopper in your sack. Use Store all first.","color":"red"}
data modify storage stations:io stack set value {id:"minecraft:hopper",count:1,components:{}}
data modify storage stations:io stack.components."minecraft:custom_name" set from storage stations:io name
summon minecraft:armor_stand ~ ~ ~ {Tags:["stations.counter"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
data modify entity @e[type=minecraft:armor_stand,tag=stations.counter,distance=..1,limit=1] equipment.mainhand set from storage stations:io stack
scoreboard players set #given stations.time 0
execute if items entity @e[type=minecraft:armor_stand,tag=stations.counter,distance=..1,limit=1] weapon.mainhand minecraft:hopper[minecraft:custom_name] run function stations:issue/slot
item replace entity @e[type=minecraft:armor_stand,tag=stations.counter,distance=..1,limit=1] weapon.mainhand with minecraft:air
kill @e[type=minecraft:armor_stand,tag=stations.counter,distance=..1,limit=1]
execute unless score #given stations.time matches 1 run return run tellraw @s {"text":"Could not deliver. Leave an inventory slot free and try again.","color":"red"}
scoreboard players remove @s sack.hopper 1
title @s actionbar {"text":"Place the hopper beside the track to list the station.","color":"green"}
