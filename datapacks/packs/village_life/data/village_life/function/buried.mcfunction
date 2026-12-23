tag @s remove vl.buried
execute positioned ~0 ~ ~0 positioned over motion_blocking_no_leaves positioned ~-18 ~-10 ~-18 if entity @s[dx=36,dy=512,dz=36] run return 0
execute positioned ~16 ~ ~0 positioned over motion_blocking_no_leaves positioned ~-18 ~-10 ~-18 if entity @s[dx=36,dy=512,dz=36] run return 0
execute positioned ~-16 ~ ~0 positioned over motion_blocking_no_leaves positioned ~-18 ~-10 ~-18 if entity @s[dx=36,dy=512,dz=36] run return 0
execute positioned ~0 ~ ~16 positioned over motion_blocking_no_leaves positioned ~-18 ~-10 ~-18 if entity @s[dx=36,dy=512,dz=36] run return 0
execute positioned ~0 ~ ~-16 positioned over motion_blocking_no_leaves positioned ~-18 ~-10 ~-18 if entity @s[dx=36,dy=512,dz=36] run return 0
tag @s add vl.buried
