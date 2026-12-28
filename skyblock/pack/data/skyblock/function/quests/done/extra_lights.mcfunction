execute if score @s sq.extra_lights matches 1.. run return 0
scoreboard players set @s sq.extra_lights 1
function skyblock:quests/had/extra_lights
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Accent lamps","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 4 × Al Lamp Iron Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests extra_lights"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
