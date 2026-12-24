$scoreboard players operation #take vl = @s sack.$(id)
scoreboard players operation #take vl < #left vl
$scoreboard players operation @s sack.$(id) -= #take vl
scoreboard players operation #left vl -= #take vl
