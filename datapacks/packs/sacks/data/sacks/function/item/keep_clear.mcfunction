# generated from sacks.manifest.ts - do not edit
$scoreboard players set @s sack.k_$(id) 0
scoreboard players set #asked sacks.calc 1
$function sacks:collect/$(id)
scoreboard players set #asked sacks.calc 0
