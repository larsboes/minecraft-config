execute at @s run execute as @e[type=minecraft:item,distance=..8,tag=!fast_leaf_decay.seen,sort=nearest,limit=1] if items entity @s contents #minecraft:logs at @s align xyz positioned ~0.5 ~ ~0.5 run function fast_leaf_decay:mark
scoreboard players reset @s fast_leaf_decay.mined.oak_log
scoreboard players reset @s fast_leaf_decay.mined.spruce_log
scoreboard players reset @s fast_leaf_decay.mined.birch_log
scoreboard players reset @s fast_leaf_decay.mined.jungle_log
scoreboard players reset @s fast_leaf_decay.mined.acacia_log
scoreboard players reset @s fast_leaf_decay.mined.dark_oak_log
scoreboard players reset @s fast_leaf_decay.mined.mangrove_log
scoreboard players reset @s fast_leaf_decay.mined.cherry_log
scoreboard players reset @s fast_leaf_decay.mined.pale_oak_log
scoreboard players reset @s fast_leaf_decay.mined.poplar_log
scoreboard players reset @s fast_leaf_decay.mined.crimson_stem
scoreboard players reset @s fast_leaf_decay.mined.warped_stem
