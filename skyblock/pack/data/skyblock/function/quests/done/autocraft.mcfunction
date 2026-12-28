execute if score @s sq.autocraft matches 1.. run return 0
scoreboard players set @s sq.autocraft 1
function skyblock:quests/had/autocraft
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Autocrafting","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Glowstone or 2 × 4k ME Storage Component or 4 × Diamond. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests autocraft"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
