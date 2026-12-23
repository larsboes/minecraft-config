scoreboard objectives add replant.mined.wheat minecraft.mined:minecraft.wheat
scoreboard objectives add replant.mined.carrots minecraft.mined:minecraft.carrots
scoreboard objectives add replant.mined.potatoes minecraft.mined:minecraft.potatoes
scoreboard objectives add replant.mined.beetroots minecraft.mined:minecraft.beetroots
scoreboard objectives add replant.mined.nether_wart minecraft.mined:minecraft.nether_wart
scoreboard objectives add replant.crops dummy
schedule function replant:scan 4t replace
