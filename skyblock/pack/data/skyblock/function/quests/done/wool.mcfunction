execute if score @s sq.wool matches 1.. run return 0
scoreboard players set @s sq.wool 1
function skyblock:quests/had/wool
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Sheep not needed","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 1 × Shears. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests wool"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
