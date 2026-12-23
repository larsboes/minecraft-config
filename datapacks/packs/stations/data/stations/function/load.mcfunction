scoreboard objectives add stations.placed minecraft.used:minecraft.hopper
scoreboard objectives add stations.time dummy
scoreboard objectives add tickets trigger
execute unless data storage stations:book stops run data modify storage stations:book stops set value []
execute unless score #next stations.time matches 2.. run scoreboard players set #next stations.time 2
function stations:directory
schedule function stations:pass 4t replace
