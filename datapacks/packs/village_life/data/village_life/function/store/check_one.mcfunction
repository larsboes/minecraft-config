execute if score #room vl matches 1 run return 0
execute store result score #one vl run data get block ~ ~ ~ Items
execute if score #one vl matches ..26 run tag @s add vl.store_open
execute if score #one vl matches ..26 run scoreboard players set #room vl 1
