bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/hostilenetworks/prediction_matrix=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/hostilenetworks/sim_chamber=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/hostilenetworks/prediction=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/hostilenetworks/prediction=true}] run bossbar set skyblock:goal name ["",{"text":"Only a simulation: ","color":"yellow"},{"text":"Simulate a Prediction","color":"white"}]
execute unless entity @s[advancements={skyblock:had/hostilenetworks/sim_chamber=true}] run bossbar set skyblock:goal name ["",{"text":"Only a simulation: ","color":"yellow"},{"text":"Craft Simulation Chamber","color":"white"}]
execute unless entity @s[advancements={skyblock:had/hostilenetworks/prediction_matrix=true}] run bossbar set skyblock:goal name ["",{"text":"Only a simulation: ","color":"yellow"},{"text":"Craft Prediction Matrix","color":"white"}]
