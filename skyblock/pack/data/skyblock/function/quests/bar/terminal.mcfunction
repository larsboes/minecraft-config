bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/glass=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/toms_storage/ts.inventory_connector=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/toms_storage/ts.storage_terminal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.storage_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"One screen for all chests: ","color":"yellow"},{"text":"Craft Storage Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.inventory_connector=true}] run bossbar set skyblock:goal name ["",{"text":"One screen for all chests: ","color":"yellow"},{"text":"Craft Inventory Connector","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/glass=true}] run bossbar set skyblock:goal name ["",{"text":"One screen for all chests: ","color":"yellow"},{"text":"Smelt 1 Glass","color":"white"}]
