bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/hostilenetworks/blank_data_model=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/hostilenetworks/data_model=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/hostilenetworks/data_model=true}] run bossbar set skyblock:goal name ["",{"text":"Know your enemy: ","color":"yellow"},{"text":"Craft any Data Model","color":"white"}]
execute unless entity @s[advancements={skyblock:had/hostilenetworks/blank_data_model=true}] run bossbar set skyblock:goal name ["",{"text":"Know your enemy: ","color":"yellow"},{"text":"Craft Model Framework","color":"white"}]
