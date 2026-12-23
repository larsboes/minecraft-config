scoreboard players set #cost vl 24
scoreboard players operation #qty vl = #t11 vl
scoreboard players operation #qty vl /= #cost vl
execute if score #qty vl matches 65.. run scoreboard players set #qty vl 64
execute if score #act vl matches 411 unless score #atlas vl matches 1 unless score @s vl.q11 = #t11 vl run return 0
execute if score #act vl matches 51 run scoreboard players set #qty vl 1
execute if score #act vl matches 311 run scoreboard players set #qty vl 5
scoreboard players set #msg vl 3
execute unless score #qty vl matches 1.. run return 0
scoreboard players operation #cost vl *= #qty vl
execute if score #cost vl > #t11 vl run return 0
scoreboard players set #left vl 0
execute if score @s sack.emerald matches 1.. run scoreboard players operation #left vl = @s sack.emerald
scoreboard players operation #left vl < #cost vl
scoreboard players operation #need vl = #cost vl
scoreboard players operation #need vl -= #left vl
execute store result storage village_life:arg payment.count int 1 run scoreboard players get #need vl
data modify storage village_life:arg payment.item set value "minecraft:emerald"
scoreboard players set #paid vl 0
execute if score #need vl matches 1.. run function village_life:request/clear with storage village_life:arg payment
execute unless score #paid vl = #need vl run return 0
execute if score #left vl matches 1.. run function village_life:request/take {id:"emerald"}
execute unless score #left vl matches 0 run return 0
scoreboard players set #out vl 1
scoreboard players operation #out vl *= #qty vl
execute store result storage village_life:arg payment.count int 1 run scoreboard players get #out vl
data modify storage village_life:arg payment.item set value "minecraft:shulker_shell"
function village_life:trades/give with storage village_life:arg payment
scoreboard players operation #purchases vl = #qty vl
scoreboard players set #msg vl 1
playsound minecraft:entity.villager.trade master @s ~ ~ ~ 1 1
tellraw @s [{"text":"Traded for "},{"score":{"name":"#out","objective":"vl"}},{"text":" shulker shell.","color":"green"}]
