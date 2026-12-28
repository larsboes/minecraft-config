bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/upgrade_base=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedbackpacks/stack_upgrade_starter_tier=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/stack_upgrade_starter_tier=true}] run bossbar set skyblock:goal name ["",{"text":"Deep pockets: ","color":"yellow"},{"text":"Craft Stack Upgrade Starter Tier","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedbackpacks/upgrade_base=true}] run bossbar set skyblock:goal name ["",{"text":"Deep pockets: ","color":"yellow"},{"text":"Craft Upgrade Base","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run bossbar set skyblock:goal name ["",{"text":"Deep pockets: ","color":"yellow"},{"text":"Craft 8 Block of Copper","color":"white"}]
