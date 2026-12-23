# generated from sacks.manifest.ts - do not edit
scoreboard players set #z sacks.calc 0
function sacks:near/z
scoreboard players add #y sacks.calc 1
execute if score #y sacks.calc matches ..8 positioned ~ ~1 ~ run function sacks:near/y
