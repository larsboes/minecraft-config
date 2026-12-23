execute unless score @s quests.elytra matches 1 run return 0
scoreboard players set @s quests.elytra 2
experience add @s 250 points
give @s minecraft:firework_rocket 32
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Wings of the End","color":"yellow"},{"text":" (250 XP, 32 × Firework Rocket)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
