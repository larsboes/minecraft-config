# generated from sacks.manifest.ts - do not edit
execute if score #v sacks.calc matches ..999 run return run execute store result storage sacks:fmt out int 1 run scoreboard players get #v sacks.calc
scoreboard players operation #t sacks.calc = #v sacks.calc
scoreboard players operation #g sacks.calc = #t sacks.calc
scoreboard players operation #g sacks.calc %= #1000 sacks.calc
scoreboard players operation #t sacks.calc /= #1000 sacks.calc
execute store result storage sacks:fmt x int 1 run scoreboard players get #g sacks.calc
data modify storage sacks:fmt k set value "p0"
execute if score #g sacks.calc matches ..9 run function sacks:fmt/pad with storage sacks:fmt
execute if score #g sacks.calc matches 10..99 run function sacks:fmt/pad1 with storage sacks:fmt
execute if score #g sacks.calc matches 100.. run function sacks:fmt/pad0 with storage sacks:fmt
execute store result storage sacks:fmt g1 int 1 run scoreboard players get #t sacks.calc
scoreboard players operation #g sacks.calc = #t sacks.calc
scoreboard players operation #g sacks.calc %= #1000 sacks.calc
scoreboard players operation #t sacks.calc /= #1000 sacks.calc
execute store result storage sacks:fmt x int 1 run scoreboard players get #g sacks.calc
data modify storage sacks:fmt k set value "p1"
execute if score #g sacks.calc matches ..9 run function sacks:fmt/pad with storage sacks:fmt
execute if score #g sacks.calc matches 10..99 run function sacks:fmt/pad1 with storage sacks:fmt
execute if score #g sacks.calc matches 100.. run function sacks:fmt/pad0 with storage sacks:fmt
execute store result storage sacks:fmt g2 int 1 run scoreboard players get #t sacks.calc
scoreboard players operation #g sacks.calc = #t sacks.calc
scoreboard players operation #g sacks.calc %= #1000 sacks.calc
scoreboard players operation #t sacks.calc /= #1000 sacks.calc
execute store result storage sacks:fmt x int 1 run scoreboard players get #g sacks.calc
data modify storage sacks:fmt k set value "p2"
execute if score #g sacks.calc matches ..9 run function sacks:fmt/pad with storage sacks:fmt
execute if score #g sacks.calc matches 10..99 run function sacks:fmt/pad1 with storage sacks:fmt
execute if score #g sacks.calc matches 100.. run function sacks:fmt/pad0 with storage sacks:fmt
execute store result storage sacks:fmt g3 int 1 run scoreboard players get #t sacks.calc
execute if score #v sacks.calc matches ..999999 run return run function sacks:fmt/join2 with storage sacks:fmt
execute if score #v sacks.calc matches ..999999999 run return run function sacks:fmt/join3 with storage sacks:fmt
function sacks:fmt/join4 with storage sacks:fmt
