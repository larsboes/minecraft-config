# generated from sacks.manifest.ts - do not edit
execute if score @s sack.tier matches 1.. run return 0
scoreboard players set @s sack.tier 1
function sacks:set_cap
tellraw @s [{"text":"Your sack collects raw materials now. ","color":"green"},{"text":"Right-click it to open the menu.","color":"gray"}]
