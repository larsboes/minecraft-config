bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/baked_potato=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/cooked_mutton=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/milk_bucket=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/shepherds_pie_block=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/shepherds_pie_block=true}] run bossbar set skyblock:goal name ["",{"text":"Dinner for four: ","color":"yellow"},{"text":"Craft Shepherd's Pie","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/milk_bucket=true}] run bossbar set skyblock:goal name ["",{"text":"Dinner for four: ","color":"yellow"},{"text":"Milk a Cow","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/cooked_mutton=true}] run bossbar set skyblock:goal name ["",{"text":"Dinner for four: ","color":"yellow"},{"text":"Cook 3 Mutton","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/baked_potato=true}] run bossbar set skyblock:goal name ["",{"text":"Dinner for four: ","color":"yellow"},{"text":"Bake 2 Potatoes","color":"white"}]
