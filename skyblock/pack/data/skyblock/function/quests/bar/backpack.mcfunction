bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/string=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/backpack=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/backpack=true}] run bossbar set skyblock:goal name ["",{"text":"Room to carry: ","color":"yellow"},{"text":"Craft Backpack","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/string=true}] run bossbar set skyblock:goal name ["",{"text":"Room to carry: ","color":"yellow"},{"text":"Get String","color":"white"}]
