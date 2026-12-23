execute unless score @s quests.fishing matches 1 run return 0
scoreboard players set @s quests.fishing 2
experience add @s 40 points
give @s minecraft:cod 8
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Tide Fishing","color":"yellow"},{"text":" (40 XP, 8 × Raw Cod)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
