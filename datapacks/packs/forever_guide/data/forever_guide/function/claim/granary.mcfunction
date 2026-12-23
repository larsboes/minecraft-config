execute unless score @s quests.granary matches 1 run return 0
scoreboard players set @s quests.granary 2
experience add @s 40 points
give @s minecraft:chest 2
give @s minecraft:oak_log 16
tellraw @s [{"text":"Reward claimed: ","color":"gold"},{"text":"Granary","color":"yellow"},{"text":" (40 XP, 2 × Chest, 16 × Oak Log)","color":"gray"}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
