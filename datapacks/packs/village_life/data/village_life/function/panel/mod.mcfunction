data modify storage village_life:arg ui set value {table:622154621}
data modify storage village_life:arg ui.name set from storage village_life:arg name
execute store result storage village_life:arg ui.level int 1 run scoreboard players get #level vl
execute store result storage village_life:arg ui.villagers int 1 run scoreboard players get #villagers vl
execute store result storage village_life:arg ui.workers int 1 run scoreboard players get #workers vl
execute store result storage village_life:arg ui.homeless int 1 run scoreboard players get #homeless vl
execute store result storage village_life:arg ui.r int 1 run scoreboard players get #radius vl
execute store result storage village_life:arg ui.days int 1 run scoreboard players get #days vl
execute store result storage village_life:arg ui.req int 1 run scoreboard players get #req vl
execute store result storage village_life:arg ui.have int 1 run scoreboard players get #have vl
execute store result storage village_life:arg ui.done int 1 run scoreboard players get #done vl
execute store result storage village_life:arg ui.g int 1 run scoreboard players get #guards vl
execute store result storage village_life:arg ui.st int 1 run scoreboard players get #store vl
execute store result storage village_life:arg ui.su int 1 run scoreboard players get #used vl
execute store result storage village_life:arg ui.cs int 1 run scoreboard players get #stored vl
execute store result storage village_life:arg ui.cd int 1 run scoreboard players get #dropped vl
scoreboard players operation #trd vl = #today vl
scoreboard players operation #trd vl -= #trader vl
execute store result storage village_life:arg ui.tr int 1 run scoreboard players get #trd vl
execute store result storage village_life:arg ui.x int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[0]
execute store result storage village_life:arg ui.y int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[1]
execute store result storage village_life:arg ui.z int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[2]
function village_life:trades/stock
execute store result storage village_life:arg ui.cap int 1 run scoreboard players get #cap vl
execute store result storage village_life:arg ui.spec int 1 run scoreboard players get #spec vl
execute store result storage village_life:arg ui.mask int 1 run scoreboard players get #mask vl
execute store result storage village_life:arg ui.refresh int 1 run scoreboard players get #refresh vl
execute store result storage village_life:arg ui.msg int 1 run scoreboard players get #msg vl
execute store result storage village_life:arg ui.paid int 1 run scoreboard players get #purchases vl
execute store result storage village_life:arg ui.c.farmer int 1 run scoreboard players get #c_farmer vl
execute store result storage village_life:arg ui.l.farmer int 1 run scoreboard players get #l0 vl
execute store result storage village_life:arg ui.f.farmer int 1 run scoreboard players get #f0 vl
execute store result storage village_life:arg ui.b.farmer int 1 run scoreboard players get #b0 vl
execute store result storage village_life:arg ui.route.farmer int 1 run scoreboard players get #r0 vl
execute store result storage village_life:arg ui.c.fisherman int 1 run scoreboard players get #c_fisherman vl
execute store result storage village_life:arg ui.l.fisherman int 1 run scoreboard players get #l1 vl
execute store result storage village_life:arg ui.f.fisherman int 1 run scoreboard players get #f1 vl
execute store result storage village_life:arg ui.b.fisherman int 1 run scoreboard players get #b1 vl
execute store result storage village_life:arg ui.route.fisherman int 1 run scoreboard players get #r1 vl
execute store result storage village_life:arg ui.c.shepherd int 1 run scoreboard players get #c_shepherd vl
execute store result storage village_life:arg ui.l.shepherd int 1 run scoreboard players get #l2 vl
execute store result storage village_life:arg ui.f.shepherd int 1 run scoreboard players get #f2 vl
execute store result storage village_life:arg ui.b.shepherd int 1 run scoreboard players get #b2 vl
execute store result storage village_life:arg ui.route.shepherd int 1 run scoreboard players get #r2 vl
execute store result storage village_life:arg ui.c.butcher int 1 run scoreboard players get #c_butcher vl
execute store result storage village_life:arg ui.l.butcher int 1 run scoreboard players get #l3 vl
execute store result storage village_life:arg ui.f.butcher int 1 run scoreboard players get #f3 vl
execute store result storage village_life:arg ui.b.butcher int 1 run scoreboard players get #b3 vl
execute store result storage village_life:arg ui.route.butcher int 1 run scoreboard players get #r3 vl
execute store result storage village_life:arg ui.c.leatherworker int 1 run scoreboard players get #c_leatherworker vl
execute store result storage village_life:arg ui.l.leatherworker int 1 run scoreboard players get #l4 vl
execute store result storage village_life:arg ui.f.leatherworker int 1 run scoreboard players get #f4 vl
execute store result storage village_life:arg ui.b.leatherworker int 1 run scoreboard players get #b4 vl
execute store result storage village_life:arg ui.route.leatherworker int 1 run scoreboard players get #r4 vl
execute store result storage village_life:arg ui.c.toolsmith int 1 run scoreboard players get #c_toolsmith vl
execute store result storage village_life:arg ui.l.toolsmith int 1 run scoreboard players get #l5 vl
execute store result storage village_life:arg ui.f.toolsmith int 1 run scoreboard players get #f5 vl
execute store result storage village_life:arg ui.b.toolsmith int 1 run scoreboard players get #b5 vl
execute store result storage village_life:arg ui.route.toolsmith int 1 run scoreboard players get #r5 vl
execute store result storage village_life:arg ui.c.armorer int 1 run scoreboard players get #c_armorer vl
execute store result storage village_life:arg ui.l.armorer int 1 run scoreboard players get #l6 vl
execute store result storage village_life:arg ui.f.armorer int 1 run scoreboard players get #f6 vl
execute store result storage village_life:arg ui.b.armorer int 1 run scoreboard players get #b6 vl
execute store result storage village_life:arg ui.route.armorer int 1 run scoreboard players get #r6 vl
execute store result storage village_life:arg ui.c.weaponsmith int 1 run scoreboard players get #c_weaponsmith vl
execute store result storage village_life:arg ui.l.weaponsmith int 1 run scoreboard players get #l7 vl
execute store result storage village_life:arg ui.f.weaponsmith int 1 run scoreboard players get #f7 vl
execute store result storage village_life:arg ui.b.weaponsmith int 1 run scoreboard players get #b7 vl
execute store result storage village_life:arg ui.route.weaponsmith int 1 run scoreboard players get #r7 vl
execute store result storage village_life:arg ui.c.fletcher int 1 run scoreboard players get #c_fletcher vl
execute store result storage village_life:arg ui.l.fletcher int 1 run scoreboard players get #l8 vl
execute store result storage village_life:arg ui.f.fletcher int 1 run scoreboard players get #f8 vl
execute store result storage village_life:arg ui.b.fletcher int 1 run scoreboard players get #b8 vl
execute store result storage village_life:arg ui.route.fletcher int 1 run scoreboard players get #r8 vl
execute store result storage village_life:arg ui.c.cleric int 1 run scoreboard players get #c_cleric vl
execute store result storage village_life:arg ui.l.cleric int 1 run scoreboard players get #l9 vl
execute store result storage village_life:arg ui.f.cleric int 1 run scoreboard players get #f9 vl
execute store result storage village_life:arg ui.b.cleric int 1 run scoreboard players get #b9 vl
execute store result storage village_life:arg ui.route.cleric int 1 run scoreboard players get #r9 vl
execute store result storage village_life:arg ui.c.librarian int 1 run scoreboard players get #c_librarian vl
execute store result storage village_life:arg ui.l.librarian int 1 run scoreboard players get #l10 vl
execute store result storage village_life:arg ui.f.librarian int 1 run scoreboard players get #f10 vl
execute store result storage village_life:arg ui.b.librarian int 1 run scoreboard players get #b10 vl
execute store result storage village_life:arg ui.route.librarian int 1 run scoreboard players get #r10 vl
execute store result storage village_life:arg ui.c.cartographer int 1 run scoreboard players get #c_cartographer vl
execute store result storage village_life:arg ui.l.cartographer int 1 run scoreboard players get #l11 vl
execute store result storage village_life:arg ui.f.cartographer int 1 run scoreboard players get #f11 vl
execute store result storage village_life:arg ui.b.cartographer int 1 run scoreboard players get #b11 vl
execute store result storage village_life:arg ui.route.cartographer int 1 run scoreboard players get #r11 vl
execute store result storage village_life:arg ui.c.mason int 1 run scoreboard players get #c_mason vl
execute store result storage village_life:arg ui.l.mason int 1 run scoreboard players get #l12 vl
execute store result storage village_life:arg ui.f.mason int 1 run scoreboard players get #f12 vl
execute store result storage village_life:arg ui.b.mason int 1 run scoreboard players get #b12 vl
execute store result storage village_life:arg ui.route.mason int 1 run scoreboard players get #r12 vl
scoreboard players operation @s vl.q0 = #t0 vl
execute store result storage village_life:arg ui.t.t0 int 1 run scoreboard players get #t0 vl
scoreboard players operation @s vl.q1 = #t1 vl
execute store result storage village_life:arg ui.t.t1 int 1 run scoreboard players get #t1 vl
scoreboard players operation @s vl.q2 = #t2 vl
execute store result storage village_life:arg ui.t.t2 int 1 run scoreboard players get #t2 vl
scoreboard players operation @s vl.q3 = #t3 vl
execute store result storage village_life:arg ui.t.t3 int 1 run scoreboard players get #t3 vl
scoreboard players operation @s vl.q4 = #t4 vl
execute store result storage village_life:arg ui.t.t4 int 1 run scoreboard players get #t4 vl
scoreboard players operation @s vl.q5 = #t5 vl
execute store result storage village_life:arg ui.t.t5 int 1 run scoreboard players get #t5 vl
scoreboard players operation @s vl.q6 = #t6 vl
execute store result storage village_life:arg ui.t.t6 int 1 run scoreboard players get #t6 vl
scoreboard players operation @s vl.q7 = #t7 vl
execute store result storage village_life:arg ui.t.t7 int 1 run scoreboard players get #t7 vl
scoreboard players operation @s vl.q8 = #t8 vl
execute store result storage village_life:arg ui.t.t8 int 1 run scoreboard players get #t8 vl
scoreboard players operation @s vl.q9 = #t9 vl
execute store result storage village_life:arg ui.t.t9 int 1 run scoreboard players get #t9 vl
scoreboard players operation @s vl.q10 = #t10 vl
execute store result storage village_life:arg ui.t.t10 int 1 run scoreboard players get #t10 vl
scoreboard players operation @s vl.q11 = #t11 vl
execute store result storage village_life:arg ui.t.t11 int 1 run scoreboard players get #t11 vl
execute store result storage village_life:arg pid int 1 run scoreboard players get @s vl.pid
function village_life:ui/put with storage village_life:arg
scoreboard players set @s vl.uiopen 1
