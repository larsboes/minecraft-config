scoreboard objectives add skyblock dummy
function skyblock:quests/load
execute unless score #keep skyblock matches 1 run function skyblock:keep_items
execute unless score #island skyblock matches 1 run function skyblock:wait
