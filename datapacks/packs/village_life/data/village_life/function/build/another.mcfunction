function village_life:load_state
execute unless score #bld_stage vl matches -1 run return 0
scoreboard players operation #bld_pick vl = #bld_active vl
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:build/search
execute if score #hits vl matches 0 run tellraw @s {"text":"No other clear plot found. Kept the previous preview.","color":"gold"}
function village_life:buildings/open
