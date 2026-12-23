# generated from sacks.manifest.ts - do not edit
execute if score @s sack.buy matches 1 run function sacks:buy/capacity
execute if score @s sack.buy matches 1 run return run function sacks:view/up/capacity
execute if score @s sack.buy matches 2 run function sacks:buy/magnet
execute if score @s sack.buy matches 2 run return run function sacks:view/up/magnet
execute if score @s sack.buy matches 3 run function sacks:buy/smelter
execute if score @s sack.buy matches 3 run return run function sacks:view/up/smelter
execute if score @s sack.buy matches 4 run function sacks:buy/mobs
execute if score @s sack.buy matches 4 run return run function sacks:view/up/mobs
execute if score @s sack.buy matches 5 run function sacks:buy/nether
execute if score @s sack.buy matches 5 run return run function sacks:view/up/nether
