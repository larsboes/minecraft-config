execute unless score @s quests.foundry_metals matches 1 run return 0
scoreboard players set @s quests.foundry_metals 2
experience add @s 100 points
give @s minecraft:emerald 12
give @s minecraft:iron_ingot 8
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Metals Without Farms","color":"yellow"},{"text":" (100 XP, 12 × Emerald, 8 × Iron Ingot)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
