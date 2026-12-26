execute if score @s sq.controller matches 1.. run return 0
scoreboard players set @s sq.controller 1
function skyblock:quests/had/controller
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A network","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 32 × Glowstone Dust. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests controller"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
