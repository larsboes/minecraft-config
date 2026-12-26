bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/iron_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/iron_crook=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/iron_crook=true}] run bossbar set skyblock:goal name ["",{"text":"A better crook: ","color":"yellow"},{"text":"Craft Iron Crook","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"A better crook: ","color":"yellow"},{"text":"Smelt 4 Iron Ingot","color":"white"}]
