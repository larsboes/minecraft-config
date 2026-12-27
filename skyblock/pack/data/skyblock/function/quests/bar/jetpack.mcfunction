bossbar set skyblock:goal max 6
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/tin_sapling=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/raw_tin=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/basic_chemical_tank=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/electrolytic_core=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/electrolytic_separator=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/jetpack=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/mekanism/jetpack=true}] run bossbar set skyblock:goal name ["",{"text":"Up, up and away: ","color":"yellow"},{"text":"Craft Jetpack","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/electrolytic_separator=true}] run bossbar set skyblock:goal name ["",{"text":"Up, up and away: ","color":"yellow"},{"text":"Craft Electrolytic Separator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/electrolytic_core=true}] run bossbar set skyblock:goal name ["",{"text":"Up, up and away: ","color":"yellow"},{"text":"Craft Electrolytic Core","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/basic_chemical_tank=true}] run bossbar set skyblock:goal name ["",{"text":"Up, up and away: ","color":"yellow"},{"text":"Craft Basic Chemical Tank","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/raw_tin=true}] run bossbar set skyblock:goal name ["",{"text":"Up, up and away: ","color":"yellow"},{"text":"Grow the Tin Tree for Raw Tin","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/tin_sapling=true}] run bossbar set skyblock:goal name ["",{"text":"Up, up and away: ","color":"yellow"},{"text":"Craft Tin Sapling","color":"white"}]
