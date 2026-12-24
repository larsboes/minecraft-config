scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.spec 0
scoreboard players operation #spec vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.spec
scoreboard players operation #mask vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_mask
scoreboard players set #stores vl 6
scoreboard players operation #earned0 vl = #mask vl
scoreboard players operation #earned0 vl %= #2 vl
scoreboard players operation #earned1 vl = #mask vl
scoreboard players set #bit vl 2
scoreboard players operation #earned1 vl /= #bit vl
scoreboard players operation #earned1 vl %= #2 vl
scoreboard players operation #earned2 vl = #mask vl
scoreboard players set #bit vl 4
scoreboard players operation #earned2 vl /= #bit vl
scoreboard players operation #earned2 vl %= #2 vl
scoreboard players operation #earned3 vl = #mask vl
scoreboard players set #bit vl 8
scoreboard players operation #earned3 vl /= #bit vl
scoreboard players operation #earned3 vl %= #2 vl
scoreboard players operation #earned4 vl = #mask vl
scoreboard players set #bit vl 16
scoreboard players operation #earned4 vl /= #bit vl
scoreboard players operation #earned4 vl %= #2 vl
scoreboard players operation #earned5 vl = #mask vl
scoreboard players set #bit vl 32
scoreboard players operation #earned5 vl /= #bit vl
scoreboard players operation #earned5 vl %= #2 vl
scoreboard players operation #earned6 vl = #mask vl
scoreboard players set #bit vl 64
scoreboard players operation #earned6 vl /= #bit vl
scoreboard players operation #earned6 vl %= #2 vl
scoreboard players operation #earned7 vl = #mask vl
scoreboard players set #bit vl 128
scoreboard players operation #earned7 vl /= #bit vl
scoreboard players operation #earned7 vl %= #2 vl
execute if score #earned0 vl matches 1 run scoreboard players add #stores vl 4
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0 0
scoreboard players operation #l0 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f0 0
scoreboard players operation #f0 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f0
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r0 0
scoreboard players operation #r0 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r0
scoreboard players set #b0 vl 0
execute if score #spec vl matches 1 run scoreboard players add #b0 vl 1
execute if score #earned2 vl matches 1 run scoreboard players add #b0 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1 0
scoreboard players operation #l1 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f1 0
scoreboard players operation #f1 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r1 0
scoreboard players operation #r1 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r1
scoreboard players set #b1 vl 0
execute if score #spec vl matches 4 run scoreboard players add #b1 vl 1
execute if score #earned7 vl matches 1 run scoreboard players add #b1 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2 0
scoreboard players operation #l2 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l2
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f2 0
scoreboard players operation #f2 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f2
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r2 0
scoreboard players operation #r2 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r2
scoreboard players set #b2 vl 0
execute if score #spec vl matches 1 run scoreboard players add #b2 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3 0
scoreboard players operation #l3 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l3
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f3 0
scoreboard players operation #f3 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f3
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r3 0
scoreboard players operation #r3 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r3
scoreboard players set #b3 vl 0
execute if score #spec vl matches 1 run scoreboard players add #b3 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4 0
scoreboard players operation #l4 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l4
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f4 0
scoreboard players operation #f4 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f4
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r4 0
scoreboard players operation #r4 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r4
scoreboard players set #b4 vl 0
execute if score #spec vl matches 3 run scoreboard players add #b4 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5 0
scoreboard players operation #l5 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l5
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f5 0
scoreboard players operation #f5 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f5
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r5 0
scoreboard players operation #r5 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r5
scoreboard players set #b5 vl 0
execute if score #spec vl matches 2 run scoreboard players add #b5 vl 1
execute if score #earned3 vl matches 1 run scoreboard players add #b5 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6 0
scoreboard players operation #l6 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l6
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f6 0
scoreboard players operation #f6 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f6
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r6 0
scoreboard players operation #r6 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r6
scoreboard players set #b6 vl 0
execute if score #spec vl matches 2 run scoreboard players add #b6 vl 1
execute if score #earned3 vl matches 1 run scoreboard players add #b6 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7 0
scoreboard players operation #l7 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l7
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f7 0
scoreboard players operation #f7 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f7
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r7 0
scoreboard players operation #r7 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r7
scoreboard players set #b7 vl 0
execute if score #earned5 vl matches 1 run scoreboard players add #b7 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8 0
scoreboard players operation #l8 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l8
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f8 0
scoreboard players operation #f8 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f8
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r8 0
scoreboard players operation #r8 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r8
scoreboard players set #b8 vl 0
execute if score #spec vl matches 4 run scoreboard players add #b8 vl 1
execute if score #earned1 vl matches 1 run scoreboard players add #b8 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9 0
scoreboard players operation #l9 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l9
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f9 0
scoreboard players operation #f9 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f9
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r9 0
scoreboard players operation #r9 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r9
scoreboard players set #b9 vl 0
execute if score #spec vl matches 4 run scoreboard players add #b9 vl 1
execute if score #earned6 vl matches 1 run scoreboard players add #b9 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10 0
scoreboard players operation #l10 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l10
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f10 0
scoreboard players operation #f10 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f10
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r10 0
scoreboard players operation #r10 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r10
scoreboard players set #b10 vl 0
execute if score #spec vl matches 3 run scoreboard players add #b10 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11 0
scoreboard players operation #l11 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l11
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f11 0
scoreboard players operation #f11 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f11
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r11 0
scoreboard players operation #r11 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r11
scoreboard players set #b11 vl 0
execute if score #spec vl matches 3 run scoreboard players add #b11 vl 1
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12 0
scoreboard players operation #l12 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.l12
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f12 0
scoreboard players operation #f12 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.f12
scoreboard players add @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r12 0
scoreboard players operation #r12 vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.r12
scoreboard players set #b12 vl 0
execute if score #spec vl matches 2 run scoreboard players add #b12 vl 1
execute if score #earned4 vl matches 1 run scoreboard players add #b12 vl 1
