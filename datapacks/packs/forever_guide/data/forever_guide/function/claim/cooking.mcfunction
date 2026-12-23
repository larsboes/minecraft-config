execute unless score @s quests.cooking matches 1 run return 0
scoreboard players set @s quests.cooking 2
experience add @s 40 points
give @s minecraft:sugar 8
give @s minecraft:egg 4
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Cooking","color":"yellow"},{"text":" (40 XP, 8 × Sugar, 4 × Egg)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
