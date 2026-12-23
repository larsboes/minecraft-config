execute unless score @s quests.village_life matches 1 run return 0
scoreboard players set @s quests.village_life 2
experience add @s 50 points
give @s minecraft:emerald 4
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Village Life","color":"yellow"},{"text":" (50 XP, 4 × Emerald)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
