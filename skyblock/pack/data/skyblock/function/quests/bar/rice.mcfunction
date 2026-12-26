bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/farmersdelight/rice=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bowl=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/cooked_rice=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/cooked_rice=true}] run bossbar set skyblock:goal name ["",{"text":"Warm meals: ","color":"yellow"},{"text":"Cook Rice","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bowl=true}] run bossbar set skyblock:goal name ["",{"text":"Warm meals: ","color":"yellow"},{"text":"Craft a Bowl","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/rice=true}] run bossbar set skyblock:goal name ["",{"text":"Warm meals: ","color":"yellow"},{"text":"Harvest Rice","color":"white"}]
