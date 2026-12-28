bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/glowstone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/living_soil=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/living_soil=true}] run bossbar set skyblock:goal name ["",{"text":"It moves: ","color":"yellow"},{"text":"Craft Living Pot Soil","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/glowstone=true}] run bossbar set skyblock:goal name ["",{"text":"It moves: ","color":"yellow"},{"text":"Craft 2 Glowstone","color":"white"}]
