bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/farmersdelight/roast_chicken_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/stuffed_pumpkin_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/shepherds_pie_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/honey_glazed_ham_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/apple_pie=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/hamburger=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/beef_stew=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/ratatouille=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/farmersdelight/diamond_knife=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/kitchen_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/kitchen_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Craft Seal of the Kitchen","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/diamond_knife=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Diamond Knife","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/ratatouille=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Ratatouille","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/beef_stew=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Beef Stew","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/hamburger=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Hamburger","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/apple_pie=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Apple Pie","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/honey_glazed_ham_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Honey Glazed Ham Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/shepherds_pie_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Shepherds Pie Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/stuffed_pumpkin_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Stuffed Pumpkin Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/farmersdelight/roast_chicken_block=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Kitchen: ","color":"yellow"},{"text":"Get 1 Roast Chicken Block","color":"white"}]
