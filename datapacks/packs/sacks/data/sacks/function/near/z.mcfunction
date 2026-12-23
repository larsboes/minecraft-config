# generated from sacks.manifest.ts - do not edit
execute if score #chests sacks.calc matches 20.. run return 0
execute if block ~ ~ ~ #sacks:containers run function sacks:near/chest
scoreboard players add #z sacks.calc 1
execute if score #z sacks.calc matches ..16 positioned ~ ~ ~1 run function sacks:near/z
