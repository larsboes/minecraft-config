execute if score @s sq.cell_4k matches 1.. run return 0
scoreboard players set @s sq.cell_4k 1
function skyblock:quests/had/cell_4k
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"More space","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 32 × Nether Quartz. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests cell_4k"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
