# As the player: run the felling at the block the log dropped from.
tag @s add timber.actor
execute as @e[type=minecraft:item,distance=..8,tag=!timber.seen,sort=nearest,limit=1] if items entity @s contents #minecraft:logs at @s align xyz positioned ~0.5 ~ ~0.5 run function timber:fell_from
tag @s remove timber.actor
