execute if score @s sq.pickup matches 1.. run return 0
scoreboard players set @s sq.pickup 1
function skyblock:quests/had/pickup
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hands free","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 8 × Slime Ball. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests pickup"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
