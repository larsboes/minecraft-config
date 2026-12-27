bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/sugar_cane=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/paper=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/book=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/book=true}] run bossbar set skyblock:goal name ["",{"text":"Paper trail: ","color":"yellow"},{"text":"Craft Book","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/paper=true}] run bossbar set skyblock:goal name ["",{"text":"Paper trail: ","color":"yellow"},{"text":"Craft 3 Paper","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/sugar_cane=true}] run bossbar set skyblock:goal name ["",{"text":"Paper trail: ","color":"yellow"},{"text":"Harvest 3 Sugar Cane","color":"white"}]
