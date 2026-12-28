execute if score @s sq.powah_cell matches 1.. run return 0
scoreboard players set @s sq.powah_cell 1
function skyblock:quests/had/powah_cell
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A place for power","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 12 × Energy Cable (Starter). ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests powah_cell"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
