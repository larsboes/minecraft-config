bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/fluix_covered_cable=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/fluix_covered_dense_cable=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/fluix_smart_dense_cable=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/fluix_smart_dense_cable=true}] run bossbar set skyblock:goal name ["",{"text":"Room for more devices: ","color":"yellow"},{"text":"Craft ME Dense Smart Cable","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/fluix_covered_dense_cable=true}] run bossbar set skyblock:goal name ["",{"text":"Room for more devices: ","color":"yellow"},{"text":"Craft ME Dense Covered Cable","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/fluix_covered_cable=true}] run bossbar set skyblock:goal name ["",{"text":"Room for more devices: ","color":"yellow"},{"text":"Craft ME Covered Cable","color":"white"}]
