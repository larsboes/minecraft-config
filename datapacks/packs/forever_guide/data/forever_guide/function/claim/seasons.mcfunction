execute unless score @s quests.seasons matches 1 run return 0
scoreboard players set @s quests.seasons 2
experience add @s 10 points
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Seasons","color":"yellow"},{"text":" (10 XP)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
