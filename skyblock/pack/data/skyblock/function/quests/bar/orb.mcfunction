bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/energizing_orb=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/energizing_rod_starter=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/steel_energized=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/steel_energized=true}] run bossbar set skyblock:goal name ["",{"text":"Lightning in a ball: ","color":"yellow"},{"text":"Make Energized Steel","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/energizing_rod_starter=true}] run bossbar set skyblock:goal name ["",{"text":"Lightning in a ball: ","color":"yellow"},{"text":"Craft Energizing Rod (Starter)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/energizing_orb=true}] run bossbar set skyblock:goal name ["",{"text":"Lightning in a ball: ","color":"yellow"},{"text":"Craft Energizing Orb","color":"white"}]
