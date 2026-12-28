execute if score @s sq.simply_light matches 1.. run return 0
scoreboard players set @s sq.simply_light 1
function skyblock:quests/had/simply_light
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Clean lighting","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Illuminant Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests simply_light"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
