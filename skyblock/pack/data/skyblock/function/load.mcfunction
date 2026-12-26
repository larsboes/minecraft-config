scoreboard objectives add skyblock dummy
function skyblock:quests/load
execute unless score #island skyblock matches 1 run function skyblock:wait
