scoreboard players add #job_found vl 1
$tellraw @a[tag=vl.j_viewer] {"text":"Claimed workstation: $(x) $(y) $(z)","color":"yellow"}
particle minecraft:end_rod ~0.5 ~1.3 ~0.5 0.3 0.5 0.3 0.02 24 force @a[tag=vl.j_viewer]
