bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/obsidian=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/flint_and_steel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherrack=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/netherrack=true}] run bossbar set skyblock:goal name ["",{"text":"Into the Nether: ","color":"yellow"},{"text":"Bring back Netherrack","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/flint_and_steel=true}] run bossbar set skyblock:goal name ["",{"text":"Into the Nether: ","color":"yellow"},{"text":"Craft Flint and Steel","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"Into the Nether: ","color":"yellow"},{"text":"Get 10 Obsidian","color":"white"}]
