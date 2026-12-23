$data modify storage stations:io input set value $(label)
execute if data storage stations:io {input:{text:""}} run return run function stations:new
data remove storage stations:io name
data modify storage stations:io name set from storage stations:io input.text
function stations:issue/hopper
