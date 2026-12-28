execute if score @s sq.drive matches 1.. run return 0
scoreboard players set @s sq.drive 1
function skyblock:quests/had/drive
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"One chest for everything","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 2 × Diamond or 32 × Certus Quartz Crystal or 64 × Redstone Dust. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests drive"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
