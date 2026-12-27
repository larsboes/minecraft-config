bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/stick=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/crook=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/crook=true}] run bossbar set skyblock:goal name ["",{"text":"By hook or by crook: ","color":"yellow"},{"text":"Craft Crook","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/stick=true}] run bossbar set skyblock:goal name ["",{"text":"By hook or by crook: ","color":"yellow"},{"text":"Craft Stick","color":"white"}]
