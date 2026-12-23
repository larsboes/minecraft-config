scoreboard players set #cdone quests.calc 0
scoreboard players set #cready quests.calc 0
execute if score @s quests.village_life matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.village_life matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.granary matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.granary matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.farm_free_greens matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.farm_free_greens matches 1 run scoreboard players add #cready quests.calc 1
execute if score @s quests.foundry_metals matches 1.. run scoreboard players add #cdone quests.calc 1
execute if score @s quests.foundry_metals matches 1 run scoreboard players add #cready quests.calc 1
scoreboard players operation #done quests.calc += #cdone quests.calc
scoreboard players operation #ready quests.calc += #cready quests.calc
