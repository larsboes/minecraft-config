execute if score @s sq.prismarine matches 1.. run return 0
scoreboard players set @s sq.prismarine 1
function skyblock:quests/had/prismarine
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The sea in the sky","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 8 × Sea Lantern. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests prismarine"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
