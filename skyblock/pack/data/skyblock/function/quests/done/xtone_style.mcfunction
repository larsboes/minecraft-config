execute if score @s sq.xtone_style matches 1.. run return 0
scoreboard players set @s sq.xtone_style 1
function skyblock:quests/had/xtone_style
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Sci-fi panels","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Xtone Tile. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests xtone_style"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
