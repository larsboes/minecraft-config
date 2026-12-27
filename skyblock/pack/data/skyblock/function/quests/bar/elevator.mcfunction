bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/ender_pearl=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/elevatorid/elevator_white=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/elevatorid/elevator_white=true}] run bossbar set skyblock:goal name ["",{"text":"Going up: ","color":"yellow"},{"text":"Craft White Elevator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/ender_pearl=true}] run bossbar set skyblock:goal name ["",{"text":"Going up: ","color":"yellow"},{"text":"Get 1 Ender Pearl","color":"white"}]
