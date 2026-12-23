# generated from sacks.manifest.ts - do not edit
scoreboard players set #fuel sacks.calc 0
scoreboard players operation #fuel sacks.calc += @s sack.coal
scoreboard players operation #fuel sacks.calc += @s sack.charcoal
scoreboard players operation #can sacks.calc = #fuel sacks.calc
scoreboard players operation #can sacks.calc *= #8 sacks.calc
scoreboard players operation #can sacks.calc < @s sack.raw_copper
scoreboard players operation #room sacks.calc = @s sack.cap
scoreboard players operation #room sacks.calc -= @s sack.copper_ingot
scoreboard players operation #can sacks.calc < #room sacks.calc
execute if score #can sacks.calc matches ..0 run return 0
scoreboard players operation @s sack.raw_copper -= #can sacks.calc
scoreboard players operation @s sack.copper_ingot += #can sacks.calc
scoreboard players operation #burn sacks.calc = #can sacks.calc
scoreboard players add #burn sacks.calc 7
scoreboard players operation #burn sacks.calc /= #8 sacks.calc
scoreboard players operation #from sacks.calc = #burn sacks.calc
scoreboard players operation #from sacks.calc < @s sack.coal
scoreboard players operation @s sack.coal -= #from sacks.calc
scoreboard players operation #burn sacks.calc -= #from sacks.calc
scoreboard players operation #from sacks.calc = #burn sacks.calc
scoreboard players operation #from sacks.calc < @s sack.charcoal
scoreboard players operation @s sack.charcoal -= #from sacks.calc
scoreboard players operation #burn sacks.calc -= #from sacks.calc
