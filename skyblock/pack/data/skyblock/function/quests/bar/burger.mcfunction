bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/farmersdelight/tomato=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/minced_beef=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/beef_patty=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/hamburger=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/hamburger=true}] run bossbar set skyblock:goal name ["",{"text":"Worth the work: ","color":"yellow"},{"text":"Craft Hamburger","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/beef_patty=true}] run bossbar set skyblock:goal name ["",{"text":"Worth the work: ","color":"yellow"},{"text":"Fry a Beef Patty","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/minced_beef=true}] run bossbar set skyblock:goal name ["",{"text":"Worth the work: ","color":"yellow"},{"text":"Cut Minced Beef","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/tomato=true}] run bossbar set skyblock:goal name ["",{"text":"Worth the work: ","color":"yellow"},{"text":"Harvest 1 Tomato","color":"white"}]
