schedule function waystones:rearm 4t replace
execute as @a[advancements={waystones:use_lodestone=true}] at @s unless block ~ ~-1 ~ minecraft:lodestone run advancement revoke @s only waystones:use_lodestone
execute as @a[advancements={waystones:use_lodestone=true}] unless items entity @s weapon.mainhand minecraft:compass[minecraft:lodestone_tracker] run advancement revoke @s only waystones:use_lodestone
