scoreboard objectives add utility.prefs trigger
scoreboard objectives add timber.mode dummy
scoreboard objectives add sack.magnet_off dummy
scoreboard objectives add sack.auto_off dummy
scoreboard objectives add vl.to_sack dummy
function utility:travel/load
schedule function utility:enable 20t replace
