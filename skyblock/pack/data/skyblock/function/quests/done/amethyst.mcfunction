execute if score @s sq.amethyst matches 1.. run return 0
scoreboard players set @s sq.amethyst 1
function skyblock:quests/had/amethyst
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Purple rain","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 8 × Tinted Glass. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests amethyst"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
