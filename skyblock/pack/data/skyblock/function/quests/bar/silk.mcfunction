bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/string=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/string_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/string=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/string=true}] run bossbar set skyblock:goal name ["",{"text":"Silk without spiders: ","color":"yellow"},{"text":"Grow the String Tree for String","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/string_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Silk without spiders: ","color":"yellow"},{"text":"Craft String Sapling","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/string=true}] run bossbar set skyblock:goal name ["",{"text":"Silk without spiders: ","color":"yellow"},{"text":"Get 8 String","color":"white"}]
