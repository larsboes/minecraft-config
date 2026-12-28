bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/netherite_ingot=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/echo_shard=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/sponge=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/phantom_membrane=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/emerald_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/amethyst_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/honeycomb_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/blue_ice=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/prismarine_bricks=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/orchard_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/orchard_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Craft Seal of the Orchard","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/prismarine_bricks=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Prismarine Bricks","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/blue_ice=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Blue Ice","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/honeycomb_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Honeycomb Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/amethyst_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Block of Amethyst","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/emerald_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Block of Emerald","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/phantom_membrane=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Phantom Membrane","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/sponge=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Sponge","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/echo_shard=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Echo Shard","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_ingot=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Orchard: ","color":"yellow"},{"text":"Get 1 Netherite Ingot","color":"white"}]
