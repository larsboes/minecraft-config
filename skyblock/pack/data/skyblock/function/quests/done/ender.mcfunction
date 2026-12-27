execute if score @s sq.ender matches 1.. run return 0
scoreboard players set @s sq.ender 1
function skyblock:quests/had/ender
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Pearls on branches","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 32 × Arrow. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests ender"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
