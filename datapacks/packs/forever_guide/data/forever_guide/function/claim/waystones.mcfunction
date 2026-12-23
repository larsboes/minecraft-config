execute unless score @s quests.waystones matches 1 run return 0
scoreboard players set @s quests.waystones 2
experience add @s 60 points
give @s minecraft:compass 1
give @s minecraft:emerald 4
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Lodestone Travel","color":"yellow"},{"text":" (60 XP, 1 × Compass, 4 × Emerald)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
