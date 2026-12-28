bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/hostilenetworks/sim_chamber=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/hostilenetworks/loot_fabricator=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/apothic_spawners/spawner=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/totem_of_undying=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/creeper_head=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/skeleton_skull=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/wither_skeleton_skull=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/dragon_breath=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/shulker_shell=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/hunter_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/hunter_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Craft Seal of the Hunter","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/shulker_shell=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Shulker Shell","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/dragon_breath=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Dragon's Breath","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/wither_skeleton_skull=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Wither Skeleton Skull","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/skeleton_skull=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Skeleton Skull","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/creeper_head=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Creeper Head","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/totem_of_undying=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Totem of Undying","color":"white"}]
execute unless entity @s[advancements={skyblock:had/apothic_spawners/spawner=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Apothic Spawner","color":"white"}]
execute unless entity @s[advancements={skyblock:had/hostilenetworks/loot_fabricator=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Loot Fabricator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/hostilenetworks/sim_chamber=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Hunter: ","color":"yellow"},{"text":"Get 1 Simulation Chamber","color":"white"}]
