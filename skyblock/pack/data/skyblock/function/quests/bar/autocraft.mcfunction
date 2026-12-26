bossbar set skyblock:goal max 7
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/ae2/calculation_processor=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/pattern_provider=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/molecular_assembler=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/crafting_unit=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/1k_crafting_storage=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/pattern_encoding_terminal=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/blank_pattern=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/blank_pattern=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Craft Blank Pattern","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/pattern_encoding_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Craft Pattern Encoding Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/1k_crafting_storage=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Craft 1k Crafting Storage","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/crafting_unit=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Craft Crafting Unit","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/molecular_assembler=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Craft Molecular Assembler","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/pattern_provider=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Craft Pattern Provider","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/calculation_processor=true}] run bossbar set skyblock:goal name ["",{"text":"Autocrafting: ","color":"yellow"},{"text":"Press a Calculation Processor","color":"white"}]
