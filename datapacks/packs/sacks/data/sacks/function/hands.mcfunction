# generated from sacks.manifest.ts - do not edit
schedule function sacks:hands 4t replace
execute as @a[scores={sack.tier=1..}] if items entity @s weapon.mainhand #sacks:materials run function sacks:refill
execute as @a[scores={sack.u_magnet=1}] unless score @s sack.magnet_off matches 1 at @s as @e[type=minecraft:item,distance=..6] unless data entity @s Thrower run tp @s ~ ~ ~
