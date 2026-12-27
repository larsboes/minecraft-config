bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/dirt=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/dirt=true}] run bossbar set skyblock:goal name ["",{"text":"More ground: ","color":"yellow"},{"text":"Grow the Dirt Tree for Dirt","color":"white"}]
