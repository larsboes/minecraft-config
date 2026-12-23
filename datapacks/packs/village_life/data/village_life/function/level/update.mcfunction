scoreboard players set #new vl 1
execute if score #villagers vl matches 6.. if score #done vl matches 1.. run scoreboard players set #new vl 2
execute if score #villagers vl matches 10.. if score #done vl matches 3.. run scoreboard players set #new vl 3
execute if score #villagers vl matches 16.. if score #done vl matches 6.. run scoreboard players set #new vl 4
execute if score #villagers vl matches 22.. if score #done vl matches 10.. run scoreboard players set #new vl 5
execute if score #villagers vl matches 28.. if score #done vl matches 15.. run scoreboard players set #new vl 6
execute if score #new vl > #level vl run function village_life:level/up
scoreboard players operation #level vl = #new vl
