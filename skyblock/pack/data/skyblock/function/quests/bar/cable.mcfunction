bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/mekanism/basic_universal_cable=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/basic_universal_cable=true}] run bossbar set skyblock:goal name ["",{"text":"Longer reach: ","color":"yellow"},{"text":"Craft Basic Universal Cable","color":"white"}]
