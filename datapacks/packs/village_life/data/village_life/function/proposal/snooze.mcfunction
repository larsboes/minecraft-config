function village_life:proposal/clear
execute store result score @s vl.day run scoreboard players get #today vl
scoreboard players add @s vl.day 1
tag @s remove vl.proposal
tag @s add vl.snooze
