execute if score @s sq.factory matches 1.. run return 0
scoreboard players set @s sq.factory 1
function skyblock:quests/had/factory
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Three at once","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Infused Alloy. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests factory"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
