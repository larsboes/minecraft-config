execute if score @s sq.enrichment matches 1.. run return 0
scoreboard players set @s sq.enrichment 1
function skyblock:quests/had/enrichment
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"More from every leaf","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 4 × Slime Ball. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests enrichment"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
