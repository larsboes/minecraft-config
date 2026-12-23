execute if entity @e[type=minecraft:block_display,tag=vl.market,distance=..0.1] if score @s vl.market = @s vl.level run return 0
execute if entity @e[type=minecraft:block_display,tag=vl.market,distance=..0.1] run kill @e[type=minecraft:block_display,tag=vl.market,distance=..0.1]
scoreboard players operation @s vl.market = @s vl.level
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:spruce_planks"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.15f,0f,-4.4f],scale:[2.3f,0.8f,0.8f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:melon"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.75f,0.8f,-4.25f],scale:[0.5f,0.5f,0.5f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:pumpkin"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.05f,0.8f,-4.25f],scale:[0.5f,0.5f,0.5f]}}
execute unless score @s vl.level matches 3.. run return 0
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:spruce_log"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.3f,0f,-4.1f],scale:[0.15f,2.25f,0.2f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:spruce_log"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[1.15f,0f,-4.1f],scale:[0.15f,2.25f,0.2f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:red_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.5f,2.25f,-4.5f],scale:[0.6f,0.22f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:white_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,2.25f,-4.5f],scale:[0.6f,0.22f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:red_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.3f,2.25f,-4.5f],scale:[0.6f,0.22f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:white_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.3f,2.25f,-4.5f],scale:[0.6f,0.22f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:red_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.9f,2.25f,-4.5f],scale:[0.6f,0.22f,1f]}}
execute unless score @s vl.level matches 4.. run return 0
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:shroomlight"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.05f,1.95f,-4.15f],scale:[0.3f,0.3f,0.3f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["vl.market"],block_state:{id:"minecraft:shroomlight"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.75f,1.95f,-4.15f],scale:[0.3f,0.3f,0.3f]}}
