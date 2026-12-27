bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/white_wool=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/white_bed=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/slept_in_bed=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/slept_in_bed=true}] run bossbar set skyblock:goal name ["",{"text":"A place to rest: ","color":"yellow"},{"text":"Sleep in it","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/white_bed=true}] run bossbar set skyblock:goal name ["",{"text":"A place to rest: ","color":"yellow"},{"text":"Craft White Bed","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/white_wool=true}] run bossbar set skyblock:goal name ["",{"text":"A place to rest: ","color":"yellow"},{"text":"Craft 3 White Wool","color":"white"}]
