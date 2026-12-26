execute if score @s sq.wings matches 1.. run return 0
scoreboard players set @s sq.wings 1
function skyblock:quests/had/wings
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Wings","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 32 × Firework Rocket. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests wings"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
