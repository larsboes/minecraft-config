execute if score @s sq.reactor matches 1.. run return 0
scoreboard players set @s sq.reactor 1
function skyblock:quests/had/reactor
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Your own reactor","color":"yellow"},{"text":". Reward: 200 XP, 10 coins, 8 × Blue Ice or 16 × Uraninite or 8 × Diamond. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests reactor"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
