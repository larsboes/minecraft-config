bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/copper_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/redstone_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/redstone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/lapis_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/lapis_lazuli=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/charcoal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/coal_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/coal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/obsidian_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/obsidian=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/obsidian=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Grow the Obsidian Tree for Obsidian","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/obsidian_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Craft Obsidian Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/coal=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Grow the Coal Tree for Coal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/coal_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Craft Coal Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/charcoal=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Smelt 8 Charcoal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/lapis_lazuli=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Grow the Lapis Tree for Lapis Lazuli","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/lapis_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Craft Lapis Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/redstone=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Grow the Redstone Tree for Redstone Dust","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/redstone_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Craft Redstone Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/copper_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Black bark: ","color":"yellow"},{"text":"Smelt 8 Copper Ingot","color":"white"}]
