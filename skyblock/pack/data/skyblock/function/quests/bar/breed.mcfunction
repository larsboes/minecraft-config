bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/bred_animals=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/bred_animals=true}] run bossbar set skyblock:goal name ["",{"text":"Baby steps: ","color":"yellow"},{"text":"Feed two animals of one kind","color":"white"}]
