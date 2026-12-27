bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/nether_star=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/beacon=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/construct_beacon=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/construct_beacon=true}] run bossbar set skyblock:goal name ["",{"text":"Light of the sky: ","color":"yellow"},{"text":"Light the beacon","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/beacon=true}] run bossbar set skyblock:goal name ["",{"text":"Light of the sky: ","color":"yellow"},{"text":"Craft Beacon","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/nether_star=true}] run bossbar set skyblock:goal name ["",{"text":"Light of the sky: ","color":"yellow"},{"text":"Beat the Wither for a Nether Star","color":"white"}]
