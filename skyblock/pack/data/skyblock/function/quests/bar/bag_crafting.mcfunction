bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/upgrade_base=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/crafting_upgrade=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/crafting_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Workshop to go: ","color":"yellow"},{"text":"Craft Crafting Upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/upgrade_base=true}] run bossbar set skyblock:goal name ["",{"text":"Workshop to go: ","color":"yellow"},{"text":"Craft Upgrade Base","color":"white"}]
