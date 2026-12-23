scoreboard players set #minx vl 2147483647
scoreboard players set #minz vl 2147483647
scoreboard players set #maxx vl -2147483647
scoreboard players set #maxz vl -2147483647
scoreboard players operation #minx vl < @e[tag=vl.member] vl.hx
scoreboard players operation #maxx vl > @e[tag=vl.member] vl.hx
scoreboard players operation #minz vl < @e[tag=vl.member] vl.hz
scoreboard players operation #maxz vl > @e[tag=vl.member] vl.hz
scoreboard players operation #cx vl = #minx vl
scoreboard players operation #cx vl += #maxx vl
scoreboard players operation #cx vl /= #2 vl
scoreboard players operation #cz vl = #minz vl
scoreboard players operation #cz vl += #maxz vl
scoreboard players operation #cz vl /= #2 vl
scoreboard players operation #spread vl = #maxx vl
scoreboard players operation #spread vl -= #minx vl
scoreboard players operation #sz2 vl = #maxz vl
scoreboard players operation #sz2 vl -= #minz vl
scoreboard players operation #spread vl > #sz2 vl
scoreboard players operation #spread vl /= #2 vl
scoreboard players operation #r vl = #spread vl
scoreboard players add #r vl 19
scoreboard players operation #r vl /= #step vl
scoreboard players operation #r vl *= #step vl
execute if score #r vl matches ..23 run scoreboard players set #r vl 24
execute if score #r vl matches 129.. run scoreboard players set #r vl 128
summon minecraft:marker ~ ~ ~ {Tags:["vl.proposal","vl.new"]}
scoreboard players operation @e[tag=vl.new] vl.pid = @s vl.pid
scoreboard players operation @e[tag=vl.new] vl.cx = #cx vl
scoreboard players operation @e[tag=vl.new] vl.cy = #cy vl
scoreboard players operation @e[tag=vl.new] vl.cz = #cz vl
scoreboard players operation @e[tag=vl.new] vl.radius = #r vl
scoreboard players operation @e[tag=vl.new] vl.count = #count vl
scoreboard players set @e[tag=vl.new] vl.ttl 45
scoreboard players set @e[tag=vl.new] vl.kind 1
execute if score #at_bell vl matches 1 run tp @e[tag=vl.new,limit=1] @e[type=minecraft:marker,tag=vl.rung,limit=1]
execute if score #at_bell vl matches 1 run scoreboard players set @e[tag=vl.new] vl.kind 2
execute if score #at_bell vl matches 0 run tag @e[tag=vl.member,nbt={Brain:{memories:{"minecraft:meeting_point":{}}}},limit=1] add vl.meet
execute if score #at_bell vl matches 0 if entity @e[tag=vl.meet] run function village_life:plan/meeting_point
execute as @e[tag=vl.new,scores={vl.kind=1}] run function village_life:proposal/to_middle
execute as @e[tag=vl.new,scores={vl.kind=1}] at @s run function village_life:site/search
execute as @e[tag=vl.new] at @s run function village_life:proposal/preview
tag @e[tag=vl.new] remove vl.new
function village_life:proposal/dialog
