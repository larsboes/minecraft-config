bossbar set skyblock:goal max 6
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/charger=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/charged_certus_quartz_crystal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/fluix_crystal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/engineering_processor=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/smooth_sky_stone_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/controller=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/controller=true}] run bossbar set skyblock:goal name ["",{"text":"A network: ","color":"yellow"},{"text":"Craft ME Controller","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/smooth_sky_stone_block=true}] run bossbar set skyblock:goal name ["",{"text":"A network: ","color":"yellow"},{"text":"Smelt 4 Smooth Sky Stone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/engineering_processor=true}] run bossbar set skyblock:goal name ["",{"text":"A network: ","color":"yellow"},{"text":"Press an Engineering Processor","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/fluix_crystal=true}] run bossbar set skyblock:goal name ["",{"text":"A network: ","color":"yellow"},{"text":"Make 4 Fluix Crystal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/charged_certus_quartz_crystal=true}] run bossbar set skyblock:goal name ["",{"text":"A network: ","color":"yellow"},{"text":"Charge a Certus Quartz Crystal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/charger=true}] run bossbar set skyblock:goal name ["",{"text":"A network: ","color":"yellow"},{"text":"Craft Charger","color":"white"}]
