execute if score @s sq.diamond matches 1.. run return 0
scoreboard players set @s sq.diamond 1
function skyblock:quests/had/diamond
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Diamonds on trees","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 4 × Block of Lapis Lazuli. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests diamond"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
