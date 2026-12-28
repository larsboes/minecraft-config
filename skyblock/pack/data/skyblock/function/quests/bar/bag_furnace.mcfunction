bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/upgrade_base=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/smelting_upgrade=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/iron_furnace_upgrade=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/iron_furnace_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Furnace to go: ","color":"yellow"},{"text":"Craft Iron Furnace Upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/smelting_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Furnace to go: ","color":"yellow"},{"text":"Craft Smelting Upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/upgrade_base=true}] run bossbar set skyblock:goal name ["",{"text":"Furnace to go: ","color":"yellow"},{"text":"Craft Upgrade Base","color":"white"}]
