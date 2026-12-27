execute if score @s sq.netherite matches 1.. run return 0
scoreboard players set @s sq.netherite 1
function skyblock:quests/had/netherite
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Ancient wood","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 16 × Gold Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests netherite"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
