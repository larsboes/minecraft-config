execute if score @s sq.star matches 1.. run return 0
scoreboard players set @s sq.star 1
function skyblock:quests/had/star
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Written in the stars","color":"yellow"},{"text":". Reward: 500 XP, 25 coins, 1 × Nether Star. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests star"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
