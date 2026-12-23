execute if score @s utility.prefs matches 1 run scoreboard players add @s timber.mode 1
execute if score @s utility.prefs matches 1 if score @s timber.mode matches 3.. run scoreboard players set @s timber.mode 0
execute if score @s utility.prefs matches 2 store success score @s sack.magnet_off unless score @s sack.magnet_off matches 1
execute if score @s utility.prefs matches 4 store success score @s sack.auto_off unless score @s sack.auto_off matches 1
execute if score @s utility.prefs matches 3 store success score @s vl.to_sack unless score @s vl.to_sack matches 1
function utility:settings
