execute as @e[type=minecraft:marker,tag=fast_leaf_decay.pulse] at @s run function fast_leaf_decay:pulse
execute if entity @e[type=minecraft:marker,tag=fast_leaf_decay.pulse] run schedule function fast_leaf_decay:pulses 1t replace
