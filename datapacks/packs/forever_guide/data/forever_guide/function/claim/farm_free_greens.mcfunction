execute unless score @s quests.farm_free_greens matches 1 run return 0
scoreboard players set @s quests.farm_free_greens 2
experience add @s 60 points
give @s minecraft:emerald 8
give @s minecraft:bone_meal 16
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Goods Without Farms","color":"yellow"},{"text":" (60 XP, 8 × Emerald, 16 × Bone Meal)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
