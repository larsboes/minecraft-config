bossbar set skyblock:goal max 6
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/inscriber=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/certus_quartz_dust=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/silicon=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/printed_silicon=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/printed_logic_processor=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/logic_processor=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/logic_processor=true}] run bossbar set skyblock:goal name ["",{"text":"Processors: ","color":"yellow"},{"text":"Press a Logic Processor","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/printed_logic_processor=true}] run bossbar set skyblock:goal name ["",{"text":"Processors: ","color":"yellow"},{"text":"Print a Logic Circuit","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/printed_silicon=true}] run bossbar set skyblock:goal name ["",{"text":"Processors: ","color":"yellow"},{"text":"Print Silicon","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/silicon=true}] run bossbar set skyblock:goal name ["",{"text":"Processors: ","color":"yellow"},{"text":"Smelt Silicon","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/certus_quartz_dust=true}] run bossbar set skyblock:goal name ["",{"text":"Processors: ","color":"yellow"},{"text":"Cut Certus Quartz Dust","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/inscriber=true}] run bossbar set skyblock:goal name ["",{"text":"Processors: ","color":"yellow"},{"text":"Craft Inscriber","color":"white"}]
