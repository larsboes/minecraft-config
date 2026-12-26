bossbar set skyblock:goal max 5
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/fluxnetworks/flux_dust=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/fluxnetworks/flux_core=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/fluxnetworks/flux_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/fluxnetworks/flux_plug=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/fluxnetworks/flux_point=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/fluxnetworks/flux_point=true}] run bossbar set skyblock:goal name ["",{"text":"Power without cables: ","color":"yellow"},{"text":"Craft Flux Point","color":"white"}]
execute unless entity @s[advancements={skyblock:had/fluxnetworks/flux_plug=true}] run bossbar set skyblock:goal name ["",{"text":"Power without cables: ","color":"yellow"},{"text":"Craft Flux Plug","color":"white"}]
execute unless entity @s[advancements={skyblock:had/fluxnetworks/flux_block=true}] run bossbar set skyblock:goal name ["",{"text":"Power without cables: ","color":"yellow"},{"text":"Craft Flux Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/fluxnetworks/flux_core=true}] run bossbar set skyblock:goal name ["",{"text":"Power without cables: ","color":"yellow"},{"text":"Craft 8 Flux Core","color":"white"}]
execute unless entity @s[advancements={skyblock:had/fluxnetworks/flux_dust=true}] run bossbar set skyblock:goal name ["",{"text":"Power without cables: ","color":"yellow"},{"text":"Craft 8 Flux Dust","color":"white"}]
