bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/wooden_shovel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/cooking_pot=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/cooking_pot=true}] run bossbar set skyblock:goal name ["",{"text":"Something is cooking: ","color":"yellow"},{"text":"Craft Cooking Pot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/wooden_shovel=true}] run bossbar set skyblock:goal name ["",{"text":"Something is cooking: ","color":"yellow"},{"text":"Craft Wooden Shovel","color":"white"}]
