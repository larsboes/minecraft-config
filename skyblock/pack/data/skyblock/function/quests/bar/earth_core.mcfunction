bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/coal_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/iron_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/gold_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/diamond_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/redstone_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/lapis_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/quartz_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bricks=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/earth_core=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/earth_core=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Craft Core of Earth","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bricks=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Bricks","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/quartz_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Quartz","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/lapis_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Lapis Lazuli","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/redstone_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Redstone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/diamond_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Diamond","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/gold_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Gold","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Copper","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Iron","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/coal_block=true}] run bossbar set skyblock:goal name ["",{"text":"Core of Earth: ","color":"yellow"},{"text":"Get 1 Block of Coal","color":"white"}]
