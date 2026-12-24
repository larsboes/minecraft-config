execute if data entity @s Offers.Recipes[].uses run return 0
execute if data entity @s CustomName run return 0
execute unless data entity @s Age run return 0
execute store result score #job_age vl run data get entity @s Age
execute unless score #job_age vl matches 0.. run return 0
$function village_life:jobs/read {memory:"$(memory)",action:"$(action)"}
