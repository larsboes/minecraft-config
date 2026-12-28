execute unless score @s sq.extra_lights matches 1 run return 0
scoreboard players set @s sq.extra_lights 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s additional_lights:al_lamp_iron_block 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
