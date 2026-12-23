execute unless score @s quests.archaeology matches 1 run return 0
scoreboard players set @s quests.archaeology 2
experience add @s 40 points
give @s minecraft:emerald 6
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Brush & Discover","color":"yellow"},{"text":" (40 XP, 6 × Emerald)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
