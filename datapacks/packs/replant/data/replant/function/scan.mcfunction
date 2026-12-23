schedule function replant:scan 4t replace
execute as @a[scores={replant.mined.wheat=1..}] at @s run function replant:hit
execute as @a[scores={replant.mined.carrots=1..}] at @s run function replant:hit
execute as @a[scores={replant.mined.potatoes=1..}] at @s run function replant:hit
execute as @a[scores={replant.mined.beetroots=1..}] at @s run function replant:hit
execute as @a[scores={replant.mined.nether_wart=1..}] at @s run function replant:hit
tag @e[type=minecraft:item,tag=!replant.seen] add replant.seen
