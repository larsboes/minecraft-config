bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/toms_storage/ts.inventory_cable=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/toms_storage/ts.inventory_cable_connector=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.inventory_cable_connector=true}] run bossbar set skyblock:goal name ["",{"text":"Cables to every chest: ","color":"yellow"},{"text":"Craft Inventory Cable Connector","color":"white"}]
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.inventory_cable=true}] run bossbar set skyblock:goal name ["",{"text":"Cables to every chest: ","color":"yellow"},{"text":"Craft Inventory Cable","color":"white"}]
