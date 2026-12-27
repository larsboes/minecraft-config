bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/campfire=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bricks=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/stove=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/stove=true}] run bossbar set skyblock:goal name ["",{"text":"The heart of the kitchen: ","color":"yellow"},{"text":"Craft Stove","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bricks=true}] run bossbar set skyblock:goal name ["",{"text":"The heart of the kitchen: ","color":"yellow"},{"text":"Craft 4 Bricks","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/campfire=true}] run bossbar set skyblock:goal name ["",{"text":"The heart of the kitchen: ","color":"yellow"},{"text":"Craft Campfire","color":"white"}]
