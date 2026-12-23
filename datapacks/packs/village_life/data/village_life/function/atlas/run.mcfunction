execute if score @s vl.act matches 1.. run return 0
function village_life:atlas/status
$execute unless data storage village_life:atlas {now:$(expected)} run return run tellraw @s {"text":"Atlas: Village changed. Action not run.","color":"gold"}
data remove storage village_life:atlas target
$data modify storage village_life:atlas choice set value {manual:$(manual),x:$(x),z:$(z)}
execute if data storage village_life:atlas {choice:{manual:1}} run data modify storage village_life:atlas target set from storage village_life:atlas choice
scoreboard players set #atlas vl 1
$scoreboard players set @s vl.act $(code)
function village_life:act_trigger
scoreboard players set #atlas vl 0
data remove storage village_life:atlas target
execute if score #msg vl matches 5 run tellraw @s {"text":"Atlas: Invalid site.","color":"gold"}
execute if score #msg vl matches 4 run tellraw @s {"text":"Village settings updated.","color":"green"}
function village_life:atlas/read
