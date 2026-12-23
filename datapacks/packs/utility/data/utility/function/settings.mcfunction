data modify storage utility:settings timber set value "Always (sneak for one log)"
execute if score @s timber.mode matches 1 run data modify storage utility:settings timber set value "Only while sneaking"
execute if score @s timber.mode matches 2 run data modify storage utility:settings timber set value "Off"
data modify storage utility:settings magnet set value "Not bought"
execute if score @s sack.u_magnet matches 1 run data modify storage utility:settings magnet set value "On"
execute if score @s sack.u_magnet matches 1 if score @s sack.magnet_off matches 1 run data modify storage utility:settings magnet set value "Off"
data modify storage utility:settings vl_sack set value "On (when Sack owned)"
execute if score @s vl.to_sack matches 1 run data modify storage utility:settings vl_sack set value "Off (storehouse only)"
function utility:settings_show with storage utility:settings
