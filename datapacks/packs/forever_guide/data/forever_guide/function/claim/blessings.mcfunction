execute unless score @s quests.blessings matches 1 run return 0
scoreboard players set @s quests.blessings 2
experience add @s 60 points
give @s minecraft:lapis_lazuli 16
give @s minecraft:experience_bottle 4
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Relic Books","color":"yellow"},{"text":" (60 XP, 16 × Lapis Lazuli, 4 × Bottle o' Enchanting)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
