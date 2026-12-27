execute if score @s sq.me_wireless matches 1.. run return 0
scoreboard players set @s sq.me_wireless 1
function skyblock:quests/had/me_wireless
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The network in your pocket","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Ender Pearl. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests me_wireless"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
