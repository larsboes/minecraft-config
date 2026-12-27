bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/photoelectric_pane=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/solar_panel_starter=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/solar_panel_starter=true}] run bossbar set skyblock:goal name ["",{"text":"Free energy: ","color":"yellow"},{"text":"Craft Solar Panel (Starter)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/photoelectric_pane=true}] run bossbar set skyblock:goal name ["",{"text":"Free energy: ","color":"yellow"},{"text":"Craft 3 Photoelectric Pane","color":"white"}]
