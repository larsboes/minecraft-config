bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/apothic_spawners/spawner=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/zombie_spawn_egg=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/zombie_spawn_egg=true}] run bossbar set skyblock:goal name ["",{"text":"Monsters on order: ","color":"yellow"},{"text":"Get a spawn egg","color":"white"}]
execute unless entity @s[advancements={skyblock:had/apothic_spawners/spawner=true}] run bossbar set skyblock:goal name ["",{"text":"Monsters on order: ","color":"yellow"},{"text":"Craft Apothic Spawner","color":"white"}]
