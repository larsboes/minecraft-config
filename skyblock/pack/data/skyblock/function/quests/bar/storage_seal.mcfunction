bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sophisticatedstorage/diamond_to_netherite_tier_upgrade=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/stack_upgrade_tier_3=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/advanced_magnet_upgrade=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/advanced_feeding_upgrade=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/advanced_void_upgrade=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedstorage/controller=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/toms_storage/ts.crafting_terminal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/toms_storage/ts.adv_wireless_terminal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/ender_chest=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/storage_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/storage_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Craft Seal of the Vault","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/ender_chest=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Ender Chest","color":"white"}]
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.adv_wireless_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Advanced Wireless Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.crafting_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Crafting Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedstorage/controller=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Storage Controller","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/advanced_void_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Advanced Void Upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/advanced_feeding_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Advanced Feeding upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/advanced_magnet_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Advanced Magnet Upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/stack_upgrade_tier_3=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Stack Upgrade Tier 3","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedstorage/diamond_to_netherite_tier_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Vault: ","color":"yellow"},{"text":"Get 1 Diamond to Netherite Tier Upgrade","color":"white"}]
