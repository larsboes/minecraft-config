# generated from sacks.manifest.ts - do not edit
scoreboard players set #y sacks.calc 0
function sacks:near/y
scoreboard players add #x sacks.calc 1
execute if score #x sacks.calc matches ..16 positioned ~1 ~ ~ run function sacks:near/x
