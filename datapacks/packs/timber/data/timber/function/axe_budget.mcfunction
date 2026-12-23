scoreboard players set #max timber 0
execute if items entity @s weapon.mainhand minecraft:wooden_axe run scoreboard players set #max timber 59
execute if items entity @s weapon.mainhand minecraft:stone_axe run scoreboard players set #max timber 131
execute if items entity @s weapon.mainhand minecraft:copper_axe run scoreboard players set #max timber 190
execute if items entity @s weapon.mainhand minecraft:iron_axe run scoreboard players set #max timber 250
execute if items entity @s weapon.mainhand minecraft:golden_axe run scoreboard players set #max timber 32
execute if items entity @s weapon.mainhand minecraft:diamond_axe run scoreboard players set #max timber 1561
execute if items entity @s weapon.mainhand minecraft:netherite_axe run scoreboard players set #max timber 2031
execute store result score #dmg timber run data get entity @s SelectedItem.components."minecraft:damage"
scoreboard players operation #max timber -= #dmg timber
scoreboard players remove #max timber 1
scoreboard players operation #budget timber < #max timber
