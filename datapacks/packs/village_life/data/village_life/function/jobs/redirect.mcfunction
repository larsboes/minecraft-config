scoreboard players add @s vl.jpage 0
execute unless score @s vl.jpage matches 0..30 run scoreboard players set @s vl.jpage 0
execute store result storage village_life:jobs origin.page int 1 run scoreboard players get @s vl.jpage
scoreboard players add @s vl.jpage 1
function village_life:jobs/search with storage village_life:jobs origin
