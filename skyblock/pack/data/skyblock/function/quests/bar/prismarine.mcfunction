bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/prismarine_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/prismarine_shard=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/prismarine_shard=true}] run bossbar set skyblock:goal name ["",{"text":"The sea in the sky: ","color":"yellow"},{"text":"Grow the Prismarine Tree for Prismarine Shard","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/prismarine_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"The sea in the sky: ","color":"yellow"},{"text":"Craft Prismarine Sapling","color":"white"}]
