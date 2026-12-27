bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/netherite_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/star_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/nether_star=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/nether_star=true}] run bossbar set skyblock:goal name ["",{"text":"Written in the stars: ","color":"yellow"},{"text":"Grow the Star Tree for Nether Star","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/star_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Written in the stars: ","color":"yellow"},{"text":"Craft Star Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Written in the stars: ","color":"yellow"},{"text":"Get 8 Netherite Ingot","color":"white"}]
