execute store success score #off sq.calc if score @s sq.bar matches 1
execute if score #off sq.calc matches 0 run scoreboard players set @s sq.bar 1
execute if score #off sq.calc matches 1 run scoreboard players set @s sq.bar 0
function skyblock:quests/goal
function skyblock:quests/do/main
