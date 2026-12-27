bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/cell_component_16k=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/item_storage_cell_16k=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/item_storage_cell_16k=true}] run bossbar set skyblock:goal name ["",{"text":"So much space: ","color":"yellow"},{"text":"Craft 16k Storage Cell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/cell_component_16k=true}] run bossbar set skyblock:goal name ["",{"text":"So much space: ","color":"yellow"},{"text":"Craft 16k Storage Component","color":"white"}]
