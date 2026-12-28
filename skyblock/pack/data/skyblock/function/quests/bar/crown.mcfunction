bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/sky_crown=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/sky_crown=true}] run bossbar set skyblock:goal name ["",{"text":"Crown of the Sky: ","color":"yellow"},{"text":"Craft Crown of the Sky","color":"white"}]
