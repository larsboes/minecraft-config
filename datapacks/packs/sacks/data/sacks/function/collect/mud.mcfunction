# generated from sacks.manifest.ts - do not edit
advancement revoke @s only sacks:collect/mud
execute unless score @s sack.tier matches 1.. run return 0
execute if score @s sack.auto_off matches 1 unless score #asked sacks.calc matches 1 run return 0
execute store result score #have sacks.calc run clear @s minecraft:mud 0
execute if score #have sacks.calc < @s sack.k_mud run scoreboard players operation @s sack.k_mud = #have sacks.calc
scoreboard players operation #keep sacks.calc = @s sack.k_mud
execute if items entity @s weapon.* minecraft:mud run scoreboard players operation #keep sacks.calc > #reserve sacks.calc
scoreboard players operation #bank sacks.calc = #have sacks.calc
scoreboard players operation #bank sacks.calc -= #keep sacks.calc
execute if score #bank sacks.calc matches ..0 run return 0
scoreboard players operation #space sacks.calc = @s sack.cap
scoreboard players operation #space sacks.calc -= @s sack.mud
execute if score #space sacks.calc matches ..0 run return run title @s actionbar ["",{"text":"Sack full: ","color":"gold"},{"object":"atlas","sprite":"block/mud"},{"text":" Mud","color":"white"},{"text":". Upgrades raise the capacity.","color":"gray"}]
scoreboard players operation #bank sacks.calc < #space sacks.calc
data modify storage sacks:tmp item set value "minecraft:mud"
execute store result storage sacks:tmp n int 1 run scoreboard players get #bank sacks.calc
function sacks:take with storage sacks:tmp
scoreboard players operation @s sack.mud += #got sacks.calc
execute unless score @s sack.ab_hold matches 1.. run title @s actionbar ["",{"text":"+","color":"green"},{"score":{"name":"#got","objective":"sacks.calc"},"color":"green"},{"text":" ","color":"white"},{"object":"atlas","sprite":"block/mud"},{"text":" Mud","color":"white"},{"text":" to the sack  ","color":"gray"},{"score":{"name":"@s","objective":"sack.mud"},"color":"yellow"}]
