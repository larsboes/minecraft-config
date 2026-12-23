# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
function sacks:item/begin with storage sacks:arg it
function sacks:item/count with storage sacks:arg it
function sacks:item/carry with storage sacks:arg it
scoreboard players operation #v sacks.calc = #c sacks.calc
function sacks:fmt
data modify storage sacks:arg it.c set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg it.cap set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = #carry sacks.calc
function sacks:fmt
data modify storage sacks:arg it.carry set from storage sacks:fmt out
scoreboard players operation #d sacks.calc = @s sack.cap
scoreboard players operation #d sacks.calc /= #20 sacks.calc
scoreboard players operation #cells sacks.calc = #c sacks.calc
scoreboard players operation #cells sacks.calc /= #d sacks.calc
execute if score #cells sacks.calc matches 0 if score #c sacks.calc matches 1.. run scoreboard players set #cells sacks.calc 1
execute if score #cells sacks.calc matches 21.. run scoreboard players set #cells sacks.calc 20
function sacks:ui/bar
scoreboard players operation #d sacks.calc = @s sack.cap
scoreboard players operation #d sacks.calc /= #100 sacks.calc
scoreboard players operation #pct sacks.calc = #c sacks.calc
scoreboard players operation #pct sacks.calc /= #d sacks.calc
execute store result storage sacks:arg it.pct int 1 run scoreboard players get #pct sacks.calc
execute if score #pct sacks.calc matches 0 if score #c sacks.calc matches 1.. run data modify storage sacks:arg it.pct set value "<1"
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
data modify storage sacks:arg it.bc set value "green"
execute if score #c sacks.calc >= #q sacks.calc run data modify storage sacks:arg it.bc set value "gold"
execute if score #c sacks.calc >= @s sack.cap run data modify storage sacks:arg it.bc set value "red"
data modify storage sacks:arg it.tc set value "yellow"
execute if score #c sacks.calc matches 0 run data modify storage sacks:arg it.tc set value "dark_gray"
function sacks:item/body with storage sacks:arg it
execute if score #c sacks.calc >= @s sack.cap run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Full: what you pick up stays in your inventory until you upgrade the capacity.","color":"red"},"width":300}
function sacks:item/takes with storage sacks:arg it
execute if score #carry sacks.calc matches 1.. run function sacks:item/put_back_button with storage sacks:arg it
function sacks:item/back with storage sacks:arg it
function sacks:ui/show with storage sacks:view
