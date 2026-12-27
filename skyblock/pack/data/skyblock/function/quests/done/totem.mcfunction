execute if score @s sq.totem matches 1.. run return 0
scoreboard players set @s sq.totem 1
function skyblock:quests/had/totem
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Second chance","color":"yellow"},{"text":". Reward: 250 XP, 13 coins, 4 × Golden Apple. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests totem"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
