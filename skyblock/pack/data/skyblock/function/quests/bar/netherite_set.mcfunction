bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/netherite_helmet=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherite_chestplate=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherite_leggings=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherite_boots=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_boots=true}] run bossbar set skyblock:goal name ["",{"text":"Dressed for anything: ","color":"yellow"},{"text":"Forge Netherite Boots","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_leggings=true}] run bossbar set skyblock:goal name ["",{"text":"Dressed for anything: ","color":"yellow"},{"text":"Forge Netherite Leggings","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_chestplate=true}] run bossbar set skyblock:goal name ["",{"text":"Dressed for anything: ","color":"yellow"},{"text":"Forge Netherite Chestplate","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_helmet=true}] run bossbar set skyblock:goal name ["",{"text":"Dressed for anything: ","color":"yellow"},{"text":"Forge Netherite Helmet","color":"white"}]
