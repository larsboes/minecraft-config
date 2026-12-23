execute unless score @s quests.replant matches 1 run return 0
scoreboard players set @s quests.replant 2
experience add @s 20 points
give @s minecraft:bone_meal 8
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Auto Replant","color":"yellow"},{"text":" (20 XP, 8 × Bone Meal)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
