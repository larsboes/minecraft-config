# Finished without a score: the old pack paid it when it was finished.
execute if entity @s[advancements={forever_guide:sacks=true}] unless score @s quests.sacks matches 1.. run scoreboard players set @s quests.sacks 2
execute if entity @s[advancements={forever_guide:timber=true}] unless score @s quests.timber matches 1.. run scoreboard players set @s quests.timber 2
execute if entity @s[advancements={forever_guide:replant=true}] unless score @s quests.replant matches 1.. run scoreboard players set @s quests.replant 2
execute if entity @s[advancements={forever_guide:seasons=true}] unless score @s quests.seasons matches 1.. run scoreboard players set @s quests.seasons 2
execute if entity @s[advancements={forever_guide:village_life=true}] unless score @s quests.village_life matches 1.. run scoreboard players set @s quests.village_life 2
execute if entity @s[advancements={forever_guide:granary=true}] unless score @s quests.granary matches 1.. run scoreboard players set @s quests.granary 2
execute if entity @s[advancements={forever_guide:farm_free_greens=true}] unless score @s quests.farm_free_greens matches 1.. run scoreboard players set @s quests.farm_free_greens 2
execute if entity @s[advancements={forever_guide:foundry_metals=true}] unless score @s quests.foundry_metals matches 1.. run scoreboard players set @s quests.foundry_metals 2
execute if entity @s[advancements={forever_guide:diamonds=true}] unless score @s quests.diamonds matches 1.. run scoreboard players set @s quests.diamonds 2
execute if entity @s[advancements={forever_guide:nether=true}] unless score @s quests.nether matches 1.. run scoreboard players set @s quests.nether 2
execute if entity @s[advancements={forever_guide:blaze=true}] unless score @s quests.blaze matches 1.. run scoreboard players set @s quests.blaze 2
execute if entity @s[advancements={forever_guide:netherite=true}] unless score @s quests.netherite matches 1.. run scoreboard players set @s quests.netherite 2
execute if entity @s[advancements={forever_guide:elytra=true}] unless score @s quests.elytra matches 1.. run scoreboard players set @s quests.elytra 2
execute if entity @s[advancements={forever_guide:cooking=true}] unless score @s quests.cooking matches 1.. run scoreboard players set @s quests.cooking 2
execute if entity @s[advancements={forever_guide:blessings=true}] unless score @s quests.blessings matches 1.. run scoreboard players set @s quests.blessings 2
execute if entity @s[advancements={forever_guide:waystones=true}] unless score @s quests.waystones matches 1.. run scoreboard players set @s quests.waystones 2
execute if entity @s[advancements={forever_guide:archaeology=true}] unless score @s quests.archaeology matches 1.. run scoreboard players set @s quests.archaeology 2
execute if entity @s[advancements={forever_guide:fishing=true}] unless score @s quests.fishing matches 1.. run scoreboard players set @s quests.fishing 2
scoreboard players set @s quests.migrated 1
function forever_guide:count/all
execute if score #done quests.calc matches 1.. run tellraw @s [{"text":"The Quest Book is new. ","color":"gold"},{"text":"Quests you finished before are marked as claimed: you already got their rewards. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
