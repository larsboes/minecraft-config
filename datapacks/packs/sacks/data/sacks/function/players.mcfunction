# generated from sacks.manifest.ts - do not edit
schedule function sacks:players 20t replace
execute as @a[tag=!sacks.v2] run function sacks:player_init
execute as @a[tag=!sacks.no_v1_items] run function sacks:remove_old_sacks
execute as @a[tag=!sacks.boxes_plain] run function sacks:merge_boxes
execute as @a unless score @s sack.pid matches 1.. store result score @s sack.pid run scoreboard players add #next sack.pid 1
scoreboard players enable @a sack.menu
scoreboard players enable @a sack.withdraw
scoreboard players enable @a sack.buy
