execute if score @s sq.obsidian matches 1.. run return 0
scoreboard players set @s sq.obsidian 1
function skyblock:quests/had/obsidian
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Black bark","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 1 × Flint and Steel. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests obsidian"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
