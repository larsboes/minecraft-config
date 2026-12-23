execute unless score @s quests.sacks matches 1 run return 0
scoreboard players set @s quests.sacks 2
experience add @s 30 points
give @s minecraft:torch 16
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Universal Sack","color":"yellow"},{"text":" (30 XP, 16 × Torch)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
