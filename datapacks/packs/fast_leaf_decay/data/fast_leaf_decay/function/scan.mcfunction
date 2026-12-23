schedule function fast_leaf_decay:scan 4t replace
execute as @a[scores={fast_leaf_decay.mined.oak_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.spruce_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.birch_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.jungle_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.acacia_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.dark_oak_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.mangrove_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.cherry_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.pale_oak_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.poplar_log=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.crimson_stem=1..}] run function fast_leaf_decay:hit
execute as @a[scores={fast_leaf_decay.mined.warped_stem=1..}] run function fast_leaf_decay:hit
tag @e[type=minecraft:item,tag=!fast_leaf_decay.seen] add fast_leaf_decay.seen
