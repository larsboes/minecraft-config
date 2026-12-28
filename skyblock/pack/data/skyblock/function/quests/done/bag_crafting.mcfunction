execute if score @s sq.bag_crafting matches 1.. run return 0
scoreboard players set @s sq.bag_crafting 1
function skyblock:quests/had/bag_crafting
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Workshop to go","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 16 × Iron Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests bag_crafting"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
