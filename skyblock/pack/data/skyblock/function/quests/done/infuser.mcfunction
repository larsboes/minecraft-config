execute if score @s sq.infuser matches 1.. run return 0
scoreboard players set @s sq.infuser 1
function skyblock:quests/had/infuser
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Infusion","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 32 × Redstone Dust. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests infuser"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
