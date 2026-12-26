execute if score @s sq.enchant matches 1.. run return 0
scoreboard players set @s sq.enchant 1
function skyblock:quests/had/enchant
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A little magic","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 32 × Lapis Lazuli. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests enchant"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
