bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/wheat_seeds=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/wheat=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bread=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/bread=true}] run bossbar set skyblock:goal name ["",{"text":"Daily bread: ","color":"yellow"},{"text":"Craft Bread","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/wheat=true}] run bossbar set skyblock:goal name ["",{"text":"Daily bread: ","color":"yellow"},{"text":"Harvest 8 Wheat","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/wheat_seeds=true}] run bossbar set skyblock:goal name ["",{"text":"Daily bread: ","color":"yellow"},{"text":"Get Wheat Seeds","color":"white"}]
