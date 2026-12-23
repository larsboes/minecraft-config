function village_life:village/refresh
scoreboard players set #msg vl 4
function village_life:manage/dispatch
execute if score #msg vl matches 4 as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s if entity @s[tag=vl.managed] run function village_life:jobs/enforce
execute if score #msg vl matches 5 run tellraw @s {"text":"Stand on an eligible block in this village.","color":"gold"}
function village_life:panel/open
