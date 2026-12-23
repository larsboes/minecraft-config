# generated from sacks.manifest.ts - do not edit
scoreboard players set #mult sacks.calc 1
scoreboard players set #short sacks.calc 0
scoreboard players set #met sacks.calc 0
scoreboard players set #need0 sacks.calc 16
scoreboard players operation #need0 sacks.calc *= #mult sacks.calc
execute store result score #have0 sacks.calc run clear @s minecraft:ender_pearl 0
scoreboard players operation #have0 sacks.calc += @s sack.ender_pearl
execute store result storage sacks:arg n0 int 1 run scoreboard players get #need0 sacks.calc
scoreboard players operation #show sacks.calc = #have0 sacks.calc
scoreboard players operation #show sacks.calc < #need0 sacks.calc
execute store result storage sacks:arg h0 int 1 run scoreboard players get #show sacks.calc
data modify storage sacks:arg col0 set value "green"
data modify storage sacks:arg st0 set value " ✔"
execute if score #have0 sacks.calc < #need0 sacks.calc run data modify storage sacks:arg col0 set value "red"
execute if score #have0 sacks.calc < #need0 sacks.calc run data modify storage sacks:arg st0 set value ""
execute if score #have0 sacks.calc < #need0 sacks.calc run scoreboard players set #short sacks.calc 1
execute if score #have0 sacks.calc >= #need0 sacks.calc run scoreboard players add #met sacks.calc 1
scoreboard players set #need1 sacks.calc 32
scoreboard players operation #need1 sacks.calc *= #mult sacks.calc
execute store result score #have1 sacks.calc run clear @s minecraft:redstone 0
scoreboard players operation #have1 sacks.calc += @s sack.redstone
execute store result storage sacks:arg n1 int 1 run scoreboard players get #need1 sacks.calc
scoreboard players operation #show sacks.calc = #have1 sacks.calc
scoreboard players operation #show sacks.calc < #need1 sacks.calc
execute store result storage sacks:arg h1 int 1 run scoreboard players get #show sacks.calc
data modify storage sacks:arg col1 set value "green"
data modify storage sacks:arg st1 set value " ✔"
execute if score #have1 sacks.calc < #need1 sacks.calc run data modify storage sacks:arg col1 set value "red"
execute if score #have1 sacks.calc < #need1 sacks.calc run data modify storage sacks:arg st1 set value ""
execute if score #have1 sacks.calc < #need1 sacks.calc run scoreboard players set #short sacks.calc 1
execute if score #have1 sacks.calc >= #need1 sacks.calc run scoreboard players add #met sacks.calc 1
execute store result storage sacks:arg met int 1 run scoreboard players get #met sacks.calc
data modify storage sacks:arg costs set value 2
execute if score #short sacks.calc matches 1 run return 0
return 1
