bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/fluix_pearl=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/wireless_receiver=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/wireless_access_point=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/dense_energy_cell=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/wireless_terminal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/wireless_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"The network in your pocket: ","color":"yellow"},{"text":"Craft Wireless Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/dense_energy_cell=true}] run bossbar set skyblock:goal name ["",{"text":"The network in your pocket: ","color":"yellow"},{"text":"Craft Dense Energy Cell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/wireless_access_point=true}] run bossbar set skyblock:goal name ["",{"text":"The network in your pocket: ","color":"yellow"},{"text":"Craft Wireless Access Point","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/wireless_receiver=true}] run bossbar set skyblock:goal name ["",{"text":"The network in your pocket: ","color":"yellow"},{"text":"Craft Wireless Receiver","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/fluix_pearl=true}] run bossbar set skyblock:goal name ["",{"text":"The network in your pocket: ","color":"yellow"},{"text":"Craft Fluix Pearl","color":"white"}]
