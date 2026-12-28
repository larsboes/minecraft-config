execute if score @s sq.ink matches 1.. run return 0
scoreboard players set @s sq.ink 1
function skyblock:quests/had/ink
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Black drops","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 1 × Book and Quill. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests ink"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
