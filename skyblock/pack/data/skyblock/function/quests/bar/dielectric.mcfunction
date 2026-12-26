bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/powah/dielectric_paste=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/iron_bars=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/dielectric_rod=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/dielectric_rod_horizontal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/powah/dielectric_casing=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/powah/dielectric_casing=true}] run bossbar set skyblock:goal name ["",{"text":"Black paste: ","color":"yellow"},{"text":"Craft Dielectric Casing","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/dielectric_rod_horizontal=true}] run bossbar set skyblock:goal name ["",{"text":"Black paste: ","color":"yellow"},{"text":"Craft Dielectric Rod (Horizontal)","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/dielectric_rod=true}] run bossbar set skyblock:goal name ["",{"text":"Black paste: ","color":"yellow"},{"text":"Craft Dielectric Rod","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_bars=true}] run bossbar set skyblock:goal name ["",{"text":"Black paste: ","color":"yellow"},{"text":"Craft Iron Bars","color":"white"}]
execute unless entity @s[advancements={skyblock:had/powah/dielectric_paste=true}] run bossbar set skyblock:goal name ["",{"text":"Black paste: ","color":"yellow"},{"text":"Craft Dielectric Paste","color":"white"}]
