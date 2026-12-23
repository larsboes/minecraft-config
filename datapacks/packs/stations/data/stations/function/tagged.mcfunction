advancement revoke @s only stations:tagged
execute unless items entity @s weapon.mainhand minecraft:name_tag[minecraft:custom_name] run return 0
scoreboard players set #steps stations.time 0
execute at @s anchored eyes positioned ^ ^ ^ run function stations:tag_ray
