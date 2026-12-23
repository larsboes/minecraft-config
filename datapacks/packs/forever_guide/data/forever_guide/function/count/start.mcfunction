scoreboard players set #cdone quests.calc 0
scoreboard players set #cready quests.calc 0
execute if score @s quests.sacks matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.sacks matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.timber matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.timber matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.replant matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.replant matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.seasons matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.seasons matches 1 run scoreboard players add #cready quests.calc 1
scoreboard players operation #done quests.calc += #cdone quests.calc
scoreboard players operation #ready quests.calc += #cready quests.calc
