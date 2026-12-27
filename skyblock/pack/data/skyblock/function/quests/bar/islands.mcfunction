bossbar set skyblock:goal max 6
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/meadow_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/cherry_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/desert_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/jungle_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/swamp_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/mushroom_island=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/mushroom_island=true}] run bossbar set skyblock:goal name ["",{"text":"Around the world: ","color":"yellow"},{"text":"Craft Mushroom Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/swamp_island=true}] run bossbar set skyblock:goal name ["",{"text":"Around the world: ","color":"yellow"},{"text":"Craft Swamp Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/jungle_island=true}] run bossbar set skyblock:goal name ["",{"text":"Around the world: ","color":"yellow"},{"text":"Craft Jungle Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/desert_island=true}] run bossbar set skyblock:goal name ["",{"text":"Around the world: ","color":"yellow"},{"text":"Craft Desert Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/cherry_island=true}] run bossbar set skyblock:goal name ["",{"text":"Around the world: ","color":"yellow"},{"text":"Craft Cherry Grove Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/meadow_island=true}] run bossbar set skyblock:goal name ["",{"text":"Around the world: ","color":"yellow"},{"text":"Craft Meadow Island","color":"white"}]
