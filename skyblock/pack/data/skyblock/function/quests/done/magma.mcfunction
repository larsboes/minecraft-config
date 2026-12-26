execute if score @s sq.magma matches 1.. run return 0
scoreboard players set @s sq.magma 1
function skyblock:quests/had/magma
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hot jelly","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Magma Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests magma"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
