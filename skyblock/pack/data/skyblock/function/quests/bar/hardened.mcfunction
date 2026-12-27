bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/capacitor_basic_large=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/capacitor_hardened=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/capacitor_hardened=true}] run bossbar set skyblock:goal name ["",{"text":"Second gear: ","color":"yellow"},{"text":"Craft Hardened Capacitor","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/capacitor_basic_large=true}] run bossbar set skyblock:goal name ["",{"text":"Second gear: ","color":"yellow"},{"text":"Craft Basic Capacitor (Large)","color":"white"}]
