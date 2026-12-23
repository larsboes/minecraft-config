schedule function village_life:players 20t replace
scoreboard players enable @a vl.act
execute as @a run execute unless score @s vl.pid matches 1.. run function village_life:pid
