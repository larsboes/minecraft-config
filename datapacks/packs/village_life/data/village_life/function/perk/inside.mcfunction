function village_life:find
execute unless entity @e[type=minecraft:marker,tag=vl.here,limit=1] run return 0
scoreboard players operation #lv vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.level
execute if score #lv vl matches 3.. run effect give @s minecraft:hero_of_the_village 5 0 true
