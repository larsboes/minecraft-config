scoreboard players set #cdone quests.calc 0
scoreboard players set #cready quests.calc 0
execute if score @s quests.diamonds matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.diamonds matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.nether matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.nether matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.blaze matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.blaze matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.netherite matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.netherite matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.elytra matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.elytra matches 1 run scoreboard players add #cready quests.calc 1
scoreboard players operation #done quests.calc += #cdone quests.calc
scoreboard players operation #ready quests.calc += #cready quests.calc
