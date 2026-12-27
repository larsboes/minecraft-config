bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/flint=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/flint_knife=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/farmersdelight/flint_knife=true}] run bossbar set skyblock:goal name ["",{"text":"Sharp ideas: ","color":"yellow"},{"text":"Craft Flint Knife","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/flint=true}] run bossbar set skyblock:goal name ["",{"text":"Sharp ideas: ","color":"yellow"},{"text":"Get 1 Flint","color":"white"}]
