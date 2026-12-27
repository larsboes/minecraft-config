bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/nether_star=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/dragon_breath=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/heart_of_the_sky=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/heart_of_the_sky=true}] run bossbar set skyblock:goal name ["",{"text":"Heart of the Sky: ","color":"yellow"},{"text":"Craft Heart Of The Sky","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/dragon_breath=true}] run bossbar set skyblock:goal name ["",{"text":"Heart of the Sky: ","color":"yellow"},{"text":"Bottle Dragon's Breath","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/nether_star=true}] run bossbar set skyblock:goal name ["",{"text":"Heart of the Sky: ","color":"yellow"},{"text":"Beat the Wither for a Nether Star","color":"white"}]
