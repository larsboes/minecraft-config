bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/enriched_iron=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/dust_steel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/ingot_steel=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/ingot_steel=true}] run bossbar set skyblock:goal name ["",{"text":"Steel: ","color":"yellow"},{"text":"Smelt Steel Ingot","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/dust_steel=true}] run bossbar set skyblock:goal name ["",{"text":"Steel: ","color":"yellow"},{"text":"Make Steel Dust","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/enriched_iron=true}] run bossbar set skyblock:goal name ["",{"text":"Steel: ","color":"yellow"},{"text":"Make Enriched Iron","color":"white"}]
