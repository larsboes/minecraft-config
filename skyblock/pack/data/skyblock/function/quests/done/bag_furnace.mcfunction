execute if score @s sq.bag_furnace matches 1.. run return 0
scoreboard players set @s sq.bag_furnace 1
function skyblock:quests/had/bag_furnace
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Furnace to go","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 32 × Coal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests bag_furnace"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
