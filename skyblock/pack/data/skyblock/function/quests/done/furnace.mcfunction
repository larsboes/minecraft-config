execute if score @s sq.furnace matches 1.. run return 0
scoreboard players set @s sq.furnace 1
function skyblock:quests/had/furnace
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Heat","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 8 × Charcoal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests furnace"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
