execute unless score @s quests.netherite matches 1 run return 0
scoreboard players set @s quests.netherite 2
experience add @s 250 points
give @s minecraft:emerald 16
give @s minecraft:golden_apple 2
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Netherite","color":"yellow"},{"text":" (250 XP, 16 × Emerald, 2 × Golden Apple)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
