scoreboard players add @s fast_leaf_decay.timer 1
execute if score @s fast_leaf_decay.timer matches 20 run function fast_leaf_decay:decay
execute if score @s fast_leaf_decay.timer matches 40 run function fast_leaf_decay:decay
execute if score @s fast_leaf_decay.timer matches 80 run function fast_leaf_decay:decay
execute if score @s fast_leaf_decay.timer matches 80.. run kill @s
