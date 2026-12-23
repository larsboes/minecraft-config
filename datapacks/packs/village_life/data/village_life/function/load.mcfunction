scoreboard objectives add vl dummy
scoreboard objectives add vl.ring minecraft.custom:minecraft.bell_ring
scoreboard objectives add vl.act trigger
scoreboard objectives add vl.pid dummy
scoreboard objectives add vl.market dummy
scoreboard objectives add vl.uiopen dummy
scoreboard objectives add vl.built dummy
scoreboard objectives add vl.border dummy
scoreboard objectives add vl.day dummy
scoreboard objectives add vl.level dummy
scoreboard objectives add vl.done dummy
scoreboard objectives add vl.req dummy
scoreboard objectives add vl.reqday dummy
scoreboard objectives add vl.trader dummy
scoreboard objectives add vl.radius dummy
scoreboard objectives add vl.name dummy
scoreboard objectives add vl.style dummy
scoreboard objectives add vl.golem dummy
scoreboard objectives add vl.bld_active dummy
scoreboard objectives add vl.bld_stage dummy
scoreboard objectives add vl.bld_day dummy
scoreboard objectives add vl.bld_x dummy
scoreboard objectives add vl.bld_y dummy
scoreboard objectives add vl.bld_z dummy
scoreboard objectives add vl.bld_mask dummy
scoreboard objectives add vl.trade_day dummy
scoreboard objectives add vl.trade_offset dummy
scoreboard objectives add vl.ttl dummy
scoreboard objectives add vl.kind dummy
scoreboard objectives add vl.cx dummy
scoreboard objectives add vl.cy dummy
scoreboard objectives add vl.cz dummy
scoreboard objectives add vl.count dummy
scoreboard objectives add vl.hx dummy
scoreboard objectives add vl.hy dummy
scoreboard objectives add vl.hz dummy
scoreboard objectives add vl.dx dummy
scoreboard objectives add vl.dz dummy
scoreboard players set #ticks_per_day vl 24000
scoreboard players set #2 vl 2
scoreboard players set #10 vl 10
scoreboard players set #step vl 4
scoreboard players set #-1 vl -1
scoreboard players set #founding vl 0
data modify storage village_life:data names set value ["Ashford","Brambleby","Cinderwick","Dunmere","Elderbrook","Fernhollow","Glimmerdale","Hazelmoor","Ivywell","Juniper Hill","Kettleby","Larkspur","Millbrook","Nettlecombe","Oakhaven","Pebblestead","Quillmere","Rosewater","Stonebridge","Thistledown","Umberfield","Willowmere","Yarrowby","Zephyr Cove"]
schedule function village_life:pass 40t replace
schedule function village_life:players 20t replace
