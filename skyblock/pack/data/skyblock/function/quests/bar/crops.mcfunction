bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/farmersdelight/cabbage_seeds=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/tomato_seeds=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/rice=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/onion=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/onion=true}] run bossbar set skyblock:goal name ["",{"text":"Strange seeds: ","color":"yellow"},{"text":"Find an Onion","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/rice=true}] run bossbar set skyblock:goal name ["",{"text":"Strange seeds: ","color":"yellow"},{"text":"Find Rice","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/tomato_seeds=true}] run bossbar set skyblock:goal name ["",{"text":"Strange seeds: ","color":"yellow"},{"text":"Find Tomato Seeds","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/cabbage_seeds=true}] run bossbar set skyblock:goal name ["",{"text":"Strange seeds: ","color":"yellow"},{"text":"Find Cabbage Seeds","color":"white"}]
