bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/iron_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/pot_rank=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/pot_rank=true}] run bossbar set skyblock:goal name ["",{"text":"Room for more: ","color":"yellow"},{"text":"Upgrade a Tree Pot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Room for more: ","color":"yellow"},{"text":"Smelt 8 Iron Ingot","color":"white"}]
