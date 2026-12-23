execute unless score @s quests.diamonds matches 1 run return 0
scoreboard players set @s quests.diamonds 2
experience add @s 80 points
give @s minecraft:golden_apple 1
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Deep Delves","color":"yellow"},{"text":" (80 XP, 1 × Golden Apple)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
