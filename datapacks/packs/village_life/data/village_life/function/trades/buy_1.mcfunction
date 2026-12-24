function village_life:village/refresh
function village_life:trades/stock
scoreboard players set #msg vl 2
execute if score #t1 vl matches 0.. run function village_life:trades/pay_1
execute if score #msg vl matches 2 run tellraw @s {"text":"That offer changed. Check the board again.","color":"gold"}
execute if score #msg vl matches 3 run tellraw @s {"text":"Not enough cobblestone for this trade.","color":"gold"}
execute if entity @s[tag=vl.modui] run return run function village_life:panel/open
function village_life:trades/open
