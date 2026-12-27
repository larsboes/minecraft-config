execute if score @s sq.experience matches 1.. run return 0
scoreboard players set @s sq.experience 1
function skyblock:quests/had/experience
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Wisdom grows on trees","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 8 × Book. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests experience"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
