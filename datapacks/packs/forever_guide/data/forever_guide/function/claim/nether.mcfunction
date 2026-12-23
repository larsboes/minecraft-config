execute unless score @s quests.nether matches 1 run return 0
scoreboard players set @s quests.nether 2
experience add @s 100 points
give @s minecraft:gold_ingot 8
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Into the Nether","color":"yellow"},{"text":" (100 XP, 8 × Gold Ingot)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
