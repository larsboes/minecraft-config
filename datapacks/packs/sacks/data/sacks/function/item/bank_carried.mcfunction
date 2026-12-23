# generated from sacks.manifest.ts - do not edit
function sacks:item/carry with storage sacks:arg it
scoreboard players operation #take sacks.calc = @s sack.cap
scoreboard players operation #take sacks.calc -= #c sacks.calc
scoreboard players operation #take sacks.calc < #carry sacks.calc
execute if score #take sacks.calc matches ..0 run return 0
execute store result storage sacks:arg it.n int 1 run scoreboard players get #take sacks.calc
function sacks:item/clear with storage sacks:arg it
function sacks:item/add with storage sacks:arg it
