execute unless score @s quests.blaze matches 1 run return 0
scoreboard players set @s quests.blaze 2
experience add @s 120 points
give @s minecraft:glass_bottle 12
give @s minecraft:emerald 6
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Blaze & Brewing","color":"yellow"},{"text":" (120 XP, 12 × Glass Bottle, 6 × Emerald)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
