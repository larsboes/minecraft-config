bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/capacitor_basic=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/capacitor_basic_tiny=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/furnator_starter=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/furnator_starter=true}] run bossbar set skyblock:goal name ["",{"text":"Burn everything: ","color":"yellow"},{"text":"Craft Furnator (Starter)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/capacitor_basic_tiny=true}] run bossbar set skyblock:goal name ["",{"text":"Burn everything: ","color":"yellow"},{"text":"Craft Basic Capacitor (Tiny)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/capacitor_basic=true}] run bossbar set skyblock:goal name ["",{"text":"Burn everything: ","color":"yellow"},{"text":"Craft Basic Capacitor","color":"white"}]
