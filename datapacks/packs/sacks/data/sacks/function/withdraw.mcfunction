# generated from sacks.manifest.ts - do not edit
scoreboard players operation #gi sacks.calc = @s sack.withdraw
scoreboard players operation #gi sacks.calc /= #10 sacks.calc
scoreboard players remove #gi sacks.calc 1
execute unless score #gi sacks.calc matches 0..1529 run return 0
scoreboard players operation #off sacks.calc = @s sack.withdraw
scoreboard players operation #off sacks.calc %= #10 sacks.calc
execute store result storage sacks:tmp i int 1 run scoreboard players get #gi sacks.calc
function sacks:item/load with storage sacks:tmp
execute if score #off sacks.calc matches 0 run return run function sacks:view/item
execute if score #off sacks.calc matches 4 run return run function sacks:item/put_back
execute if score #off sacks.calc matches 1 run scoreboard players set #n sacks.calc 1
execute if score #off sacks.calc matches 2 run scoreboard players set #n sacks.calc 16
execute if score #off sacks.calc matches 3 run scoreboard players set #n sacks.calc 64
execute if score #off sacks.calc matches 1..3 run function sacks:item/take
