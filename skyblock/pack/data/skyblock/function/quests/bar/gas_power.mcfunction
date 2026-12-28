bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/electrolytic_core=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/steel_casing=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanismgenerators/gas_burning_generator=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanismgenerators/gas_burning_generator=true}] run bossbar set skyblock:goal name ["",{"text":"Gas power: ","color":"yellow"},{"text":"Craft Gas-Burning Generator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/steel_casing=true}] run bossbar set skyblock:goal name ["",{"text":"Gas power: ","color":"yellow"},{"text":"Craft 2 Steel Casing","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/electrolytic_core=true}] run bossbar set skyblock:goal name ["",{"text":"Gas power: ","color":"yellow"},{"text":"Craft Electrolytic Core","color":"white"}]
