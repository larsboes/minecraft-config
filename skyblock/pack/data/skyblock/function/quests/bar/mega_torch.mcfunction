bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/glowstone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/mega_torch=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/mega_torch=true}] run bossbar set skyblock:goal name ["",{"text":"No more visitors: ","color":"yellow"},{"text":"Craft Mega Torch","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/glowstone=true}] run bossbar set skyblock:goal name ["",{"text":"No more visitors: ","color":"yellow"},{"text":"Craft Glowstone","color":"white"}]
