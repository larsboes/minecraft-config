bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/beetroot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/carrot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/potato=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/cabbage=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/vegetable_soup=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/vegetable_soup=true}] run bossbar set skyblock:goal name ["",{"text":"Five a day: ","color":"yellow"},{"text":"Cook Vegetable Soup","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/cabbage=true}] run bossbar set skyblock:goal name ["",{"text":"Five a day: ","color":"yellow"},{"text":"Harvest 1 Cabbage","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/potato=true}] run bossbar set skyblock:goal name ["",{"text":"Five a day: ","color":"yellow"},{"text":"Harvest 1 Potato","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/carrot=true}] run bossbar set skyblock:goal name ["",{"text":"Five a day: ","color":"yellow"},{"text":"Harvest 1 Carrot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/beetroot=true}] run bossbar set skyblock:goal name ["",{"text":"Five a day: ","color":"yellow"},{"text":"Harvest 1 Beetroot","color":"white"}]
