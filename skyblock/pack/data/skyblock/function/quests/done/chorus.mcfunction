execute if score @s sq.chorus matches 1.. run return 0
scoreboard players set @s sq.chorus 1
function skyblock:quests/had/chorus
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Pop","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 32 × Purpur Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests chorus"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
