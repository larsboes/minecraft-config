function village_life:proposal/clear
tag @s remove vl.proposal
tag @s add vl.village
execute store result score @s vl.name run random value 1..24
scoreboard players operation @s vl.day = #today vl
scoreboard players set @s vl.level 1
scoreboard players set @s vl.done 0
scoreboard players set @s vl.req 0
scoreboard players operation @s vl.reqday = #today vl
scoreboard players operation @s vl.trader = #today vl
scoreboard players set @s vl.golem 0
