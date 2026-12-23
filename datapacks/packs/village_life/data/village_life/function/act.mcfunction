scoreboard players operation #act vl = @s vl.act
scoreboard players set #stored vl 0
scoreboard players set #dropped vl 0
scoreboard players set @s vl.act 0
execute unless score #atlas vl matches 1 run scoreboard players set @s[tag=vl.modui] vl.uiopen 3
function village_life:time
tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine
scoreboard players operation #pid vl = @s vl.pid
execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid vl run tag @s add vl.mine
execute if score #act vl matches 3 run return run function village_life:proposal/build
execute if score #act vl matches 4 run return run function village_life:proposal/another
execute if score #act vl matches 5 run return run function village_life:proposal/stand
execute if score #act vl matches 7 run return run function village_life:proposal/adopt
execute if score #act vl matches 6 as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run return run function village_life:proposal/snooze
execute if score #act vl matches 9 run return 0
function village_life:find
execute if score #act vl matches 8 unless entity @e[type=minecraft:marker,tag=vl.here,limit=1] if entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return run function village_life:proposal/dialog
execute unless entity @e[type=minecraft:marker,tag=vl.here,limit=1] run return run function village_life:note/away
execute if score #act vl matches 1 run return run function village_life:village/collect
execute if score #act vl matches 2 run return run function village_life:village/deliver
execute if score #act vl matches 10 run return run function village_life:buildings/open
execute if score #act vl matches 15 run return run function village_life:border/show
execute if score #act vl matches 11 run return run function village_life:trades/open
execute if score #act vl matches 16 run return run function village_life:build/another
execute if score #act vl matches 12 run return run function village_life:build/confirm
execute if score #act vl matches 13 run return run function village_life:build/cancel
execute if score #act vl matches 14 run return run function village_life:build/supply
execute if score #act vl matches 20 run return run function village_life:build/pick_1
execute if score #act vl matches 21 run return run function village_life:build/pick_2
execute if score #act vl matches 22 run return run function village_life:build/pick_3
execute if score #act vl matches 23 run return run function village_life:build/pick_4
execute if score #act vl matches 24 run return run function village_life:build/pick_5
execute if score #act vl matches 25 run return run function village_life:build/pick_6
execute if score #act vl matches 26 run return run function village_life:build/pick_7
execute if score #act vl matches 27 run return run function village_life:build/pick_8
execute if score #act vl matches 40 run return run function village_life:trades/do_1
execute if score #act vl matches 41 run return run function village_life:trades/do_2
execute if score #act vl matches 42 run return run function village_life:trades/do_3
execute if score #act vl matches 43 run return run function village_life:trades/do_4
execute if score #act vl matches 44 run return run function village_life:trades/do_5
execute if score #act vl matches 45 run return run function village_life:trades/do_6
execute if score #act vl matches 46 run return run function village_life:trades/do_7
execute if score #act vl matches 47 run return run function village_life:trades/do_8
execute if score #act vl matches 48 run return run function village_life:trades/do_9
execute if score #act vl matches 49 run return run function village_life:trades/do_10
execute if score #act vl matches 50 run return run function village_life:trades/do_11
execute if score #act vl matches 51 run return run function village_life:trades/do_12
execute if score #act vl matches 8 run return run function village_life:panel/open
