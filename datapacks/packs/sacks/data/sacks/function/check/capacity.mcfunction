# generated from sacks.manifest.ts - do not edit
execute if score @s sack.tier matches 11.. run return 0
execute if score @s sack.tier matches 1 run return run function sacks:check/tier2
return run function sacks:check/tier3
