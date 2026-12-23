summon minecraft:marker ~ ~ ~ {Tags:["vl.rung"]}
scoreboard players set #at_bell vl 1
function village_life:plan/start
kill @e[type=minecraft:marker,tag=vl.rung]
