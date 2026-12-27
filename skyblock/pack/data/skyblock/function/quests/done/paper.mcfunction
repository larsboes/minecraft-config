execute if score @s sq.paper matches 1.. run return 0
scoreboard players set @s sq.paper 1
function skyblock:quests/had/paper
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Paper trail","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Lapis Lazuli. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests paper"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
