execute if score @s sq.cell_16k matches 1.. run return 0
scoreboard players set @s sq.cell_16k 1
function skyblock:quests/had/cell_16k
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"So much space","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 16 × Block of Quartz. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests cell_16k"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
