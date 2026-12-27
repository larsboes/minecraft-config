bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/import_bus=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/export_bus=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/interface=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/storage_bus=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/storage_bus=true}] run bossbar set skyblock:goal name ["",{"text":"In and out: ","color":"yellow"},{"text":"Craft ME Storage Bus","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/interface=true}] run bossbar set skyblock:goal name ["",{"text":"In and out: ","color":"yellow"},{"text":"Craft ME Interface","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/export_bus=true}] run bossbar set skyblock:goal name ["",{"text":"In and out: ","color":"yellow"},{"text":"Craft ME Export Bus","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/import_bus=true}] run bossbar set skyblock:goal name ["",{"text":"In and out: ","color":"yellow"},{"text":"Craft ME Import Bus","color":"white"}]
