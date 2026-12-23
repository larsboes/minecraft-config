execute unless score @s quests.timber matches 1 run return 0
scoreboard players set @s quests.timber 2
experience add @s 20 points
give @s minecraft:bread 8
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Timber","color":"yellow"},{"text":" (20 XP, 8 × Bread)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
