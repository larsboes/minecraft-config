$execute unless data storage stations:book stops[{id:$(id)}] run return run tellraw @s {"text":"Station no longer listed. Open Tickets again.","color":"red"}
data remove storage stations:io name
$data modify storage stations:io name set from storage stations:book stops[{id:$(id)}].button.label
function stations:issue/paper
