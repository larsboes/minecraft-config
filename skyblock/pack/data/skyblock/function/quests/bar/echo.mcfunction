bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/amethyst_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/echo_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/echo_shard=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/echo_shard=true}] run bossbar set skyblock:goal name ["",{"text":"Whispers: ","color":"yellow"},{"text":"Grow the Echo Tree for Echo Shard","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/echo_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Whispers: ","color":"yellow"},{"text":"Craft Echo Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/amethyst_block=true}] run bossbar set skyblock:goal name ["",{"text":"Whispers: ","color":"yellow"},{"text":"Craft 8 Block of Amethyst","color":"white"}]
