# generated from sacks.manifest.ts - do not edit
scoreboard players set @s sack.tier 2
give @s minecraft:bundle[minecraft:item_name={"text":"Sack","italic":false,"color":"gold"},minecraft:custom_data={"sack":"universal"},minecraft:lore=[{"text":"Collects raw materials as you pick them up.","italic":false,"color":"gray"},{"text":"Right-click in hand to open the menu.","italic":false,"color":"gold"},{"text":"/trigger sack.menu","italic":false,"color":"dark_gray"}]]
tellraw @s [{"text":"Sacks v2: ","color":"gold"},{"text":"your four sacks are now one, at tier 2 (6912 of each material). Everything you stored is still there.","color":"green"}]
