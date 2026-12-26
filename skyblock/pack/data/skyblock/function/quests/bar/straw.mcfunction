bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/farmersdelight/straw=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/canvas=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/canvas=true}] run bossbar set skyblock:goal name ["",{"text":"Last straw: ","color":"yellow"},{"text":"Craft Canvas","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/straw=true}] run bossbar set skyblock:goal name ["",{"text":"Last straw: ","color":"yellow"},{"text":"Cut 4 Straw","color":"white"}]
