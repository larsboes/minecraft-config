kill @e[tag=vl.ghost,distance=..10]
execute if score @s vl.style matches 1 run function village_life:post/build_spruce
execute if score @s vl.style matches 2 run function village_life:post/build_oak
execute if score @s vl.style matches 3 run function village_life:post/build_dark_oak
summon minecraft:text_display ~0.5 ~5.4 ~0.5 {Tags:["vl.sign"],billboard:"center",see_through:0b}
particle minecraft:happy_villager ~0.5 ~2 ~0.5 1.2 1.5 1.2 0 40
particle minecraft:cloud ~0.5 ~0.2 ~0.5 1 0.1 1 0.02 20
playsound minecraft:block.wood.place master @a ~ ~ ~ 1 0.8
playsound minecraft:block.bell.use master @a ~ ~ ~ 1 1
