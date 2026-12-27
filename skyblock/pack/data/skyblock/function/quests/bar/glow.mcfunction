bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/glowstone_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/glowstone_dust=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/glowstone_dust=true}] run bossbar set skyblock:goal name ["",{"text":"Light on a branch: ","color":"yellow"},{"text":"Grow the Glowstone Tree for Glowstone Dust","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/glowstone_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Light on a branch: ","color":"yellow"},{"text":"Craft Glowstone Sapling","color":"white"}]
