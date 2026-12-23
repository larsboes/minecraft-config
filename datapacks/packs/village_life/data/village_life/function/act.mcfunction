scoreboard players operation #act vl = @s vl.act
scoreboard players set #stored vl 0
scoreboard players set #dropped vl 0
scoreboard players set #msg vl 0
scoreboard players set #purchases vl 0
scoreboard players set @s vl.act 0
execute unless score #atlas vl matches 1 run scoreboard players set @s[tag=vl.modui] vl.uiopen 3
function village_life:time
tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine
scoreboard players operation #pid vl = @s vl.pid
execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid vl run tag @s add vl.mine
execute if score #act vl matches 3 run return run function village_life:proposal/build
execute if score #act vl matches 4 run return run function village_life:proposal/another
execute if score #act vl matches 5 run return run function village_life:proposal/stand
execute if score #act vl matches 7 run return run function village_life:proposal/adopt
execute if score #act vl matches 6 as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run return run function village_life:proposal/snooze
execute if score #act vl matches 9 run return 0
function village_life:find
execute if score #act vl matches 8 unless entity @e[type=minecraft:marker,tag=vl.here,limit=1] if entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return run function village_life:proposal/dialog
execute unless entity @e[type=minecraft:marker,tag=vl.here,limit=1] run return run function village_life:note/away
execute if score #act vl matches 1 run return run function village_life:village/collect
execute if score #act vl matches 2 run return run function village_life:village/deliver
execute if score #act vl matches 10 run return run function village_life:buildings/open
execute if score #act vl matches 15 run return run function village_life:border/show
execute if score #act vl matches 11 run return run function village_life:trades/open
execute if score #act vl matches 16 run return run function village_life:build/another
execute if score #act vl matches 12 run return run function village_life:build/confirm
execute if score #act vl matches 13 run return run function village_life:build/cancel
execute if score #act vl matches 14 run return run function village_life:build/supply
execute if score #act vl matches 20 run return run function village_life:build/pick_1
execute if score #act vl matches 21 run return run function village_life:build/pick_2
execute if score #act vl matches 22 run return run function village_life:build/pick_3
execute if score #act vl matches 23 run return run function village_life:build/pick_4
execute if score #act vl matches 24 run return run function village_life:build/pick_5
execute if score #act vl matches 25 run return run function village_life:build/pick_6
execute if score #act vl matches 26 run return run function village_life:build/pick_7
execute if score #act vl matches 27 run return run function village_life:build/pick_8
execute if score #act vl matches 250 run return run function village_life:manage/apply
execute if score #act vl matches 251 run return run function village_life:manage/apply
execute if score #act vl matches 252 run return run function village_life:manage/apply
execute if score #act vl matches 253 run return run function village_life:manage/apply
execute if score #act vl matches 254 run return run function village_life:manage/apply
execute if score #act vl matches 100 run return run function village_life:manage/apply
execute if score #act vl matches 101 run return run function village_life:manage/apply
execute if score #act vl matches 102 run return run function village_life:manage/apply
execute if score #act vl matches 103 run return run function village_life:manage/apply
execute if score #act vl matches 104 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_0
execute if score #act vl matches 105 run return run function village_life:manage/apply
execute if score #act vl matches 106 run return run function village_life:manage/apply
execute if score #act vl matches 107 run return run function village_life:manage/apply
execute if score #act vl matches 110 run return run function village_life:manage/apply
execute if score #act vl matches 111 run return run function village_life:manage/apply
execute if score #act vl matches 112 run return run function village_life:manage/apply
execute if score #act vl matches 113 run return run function village_life:manage/apply
execute if score #act vl matches 114 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_1
execute if score #act vl matches 115 run return run function village_life:manage/apply
execute if score #act vl matches 116 run return run function village_life:manage/apply
execute if score #act vl matches 117 run return run function village_life:manage/apply
execute if score #act vl matches 120 run return run function village_life:manage/apply
execute if score #act vl matches 121 run return run function village_life:manage/apply
execute if score #act vl matches 122 run return run function village_life:manage/apply
execute if score #act vl matches 123 run return run function village_life:manage/apply
execute if score #act vl matches 124 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_2
execute if score #act vl matches 125 run return run function village_life:manage/apply
execute if score #act vl matches 126 run return run function village_life:manage/apply
execute if score #act vl matches 127 run return run function village_life:manage/apply
execute if score #act vl matches 130 run return run function village_life:manage/apply
execute if score #act vl matches 131 run return run function village_life:manage/apply
execute if score #act vl matches 132 run return run function village_life:manage/apply
execute if score #act vl matches 133 run return run function village_life:manage/apply
execute if score #act vl matches 134 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_3
execute if score #act vl matches 135 run return run function village_life:manage/apply
execute if score #act vl matches 136 run return run function village_life:manage/apply
execute if score #act vl matches 137 run return run function village_life:manage/apply
execute if score #act vl matches 140 run return run function village_life:manage/apply
execute if score #act vl matches 141 run return run function village_life:manage/apply
execute if score #act vl matches 142 run return run function village_life:manage/apply
execute if score #act vl matches 143 run return run function village_life:manage/apply
execute if score #act vl matches 144 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_4
execute if score #act vl matches 145 run return run function village_life:manage/apply
execute if score #act vl matches 146 run return run function village_life:manage/apply
execute if score #act vl matches 147 run return run function village_life:manage/apply
execute if score #act vl matches 150 run return run function village_life:manage/apply
execute if score #act vl matches 151 run return run function village_life:manage/apply
execute if score #act vl matches 152 run return run function village_life:manage/apply
execute if score #act vl matches 153 run return run function village_life:manage/apply
execute if score #act vl matches 154 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_5
execute if score #act vl matches 155 run return run function village_life:manage/apply
execute if score #act vl matches 156 run return run function village_life:manage/apply
execute if score #act vl matches 157 run return run function village_life:manage/apply
execute if score #act vl matches 160 run return run function village_life:manage/apply
execute if score #act vl matches 161 run return run function village_life:manage/apply
execute if score #act vl matches 162 run return run function village_life:manage/apply
execute if score #act vl matches 163 run return run function village_life:manage/apply
execute if score #act vl matches 164 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_6
execute if score #act vl matches 165 run return run function village_life:manage/apply
execute if score #act vl matches 166 run return run function village_life:manage/apply
execute if score #act vl matches 167 run return run function village_life:manage/apply
execute if score #act vl matches 170 run return run function village_life:manage/apply
execute if score #act vl matches 171 run return run function village_life:manage/apply
execute if score #act vl matches 172 run return run function village_life:manage/apply
execute if score #act vl matches 173 run return run function village_life:manage/apply
execute if score #act vl matches 174 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_7
execute if score #act vl matches 175 run return run function village_life:manage/apply
execute if score #act vl matches 176 run return run function village_life:manage/apply
execute if score #act vl matches 177 run return run function village_life:manage/apply
execute if score #act vl matches 180 run return run function village_life:manage/apply
execute if score #act vl matches 181 run return run function village_life:manage/apply
execute if score #act vl matches 182 run return run function village_life:manage/apply
execute if score #act vl matches 183 run return run function village_life:manage/apply
execute if score #act vl matches 184 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_8
execute if score #act vl matches 185 run return run function village_life:manage/apply
execute if score #act vl matches 186 run return run function village_life:manage/apply
execute if score #act vl matches 187 run return run function village_life:manage/apply
execute if score #act vl matches 190 run return run function village_life:manage/apply
execute if score #act vl matches 191 run return run function village_life:manage/apply
execute if score #act vl matches 192 run return run function village_life:manage/apply
execute if score #act vl matches 193 run return run function village_life:manage/apply
execute if score #act vl matches 194 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_9
execute if score #act vl matches 195 run return run function village_life:manage/apply
execute if score #act vl matches 196 run return run function village_life:manage/apply
execute if score #act vl matches 197 run return run function village_life:manage/apply
execute if score #act vl matches 200 run return run function village_life:manage/apply
execute if score #act vl matches 201 run return run function village_life:manage/apply
execute if score #act vl matches 202 run return run function village_life:manage/apply
execute if score #act vl matches 203 run return run function village_life:manage/apply
execute if score #act vl matches 204 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_10
execute if score #act vl matches 205 run return run function village_life:manage/apply
execute if score #act vl matches 206 run return run function village_life:manage/apply
execute if score #act vl matches 207 run return run function village_life:manage/apply
execute if score #act vl matches 210 run return run function village_life:manage/apply
execute if score #act vl matches 211 run return run function village_life:manage/apply
execute if score #act vl matches 212 run return run function village_life:manage/apply
execute if score #act vl matches 213 run return run function village_life:manage/apply
execute if score #act vl matches 214 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_11
execute if score #act vl matches 215 run return run function village_life:manage/apply
execute if score #act vl matches 216 run return run function village_life:manage/apply
execute if score #act vl matches 217 run return run function village_life:manage/apply
execute if score #act vl matches 220 run return run function village_life:manage/apply
execute if score #act vl matches 221 run return run function village_life:manage/apply
execute if score #act vl matches 222 run return run function village_life:manage/apply
execute if score #act vl matches 223 run return run function village_life:manage/apply
execute if score #act vl matches 224 run return run execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:jobs/locate_12
execute if score #act vl matches 225 run return run function village_life:manage/apply
execute if score #act vl matches 226 run return run function village_life:manage/apply
execute if score #act vl matches 227 run return run function village_life:manage/apply
execute if score #act vl matches 17 run return run function village_life:manage/apply
execute if score #act vl matches 18 run return run function village_life:manage/apply
execute if score #act vl matches 19 run return run function village_life:manage/apply
execute if score #act vl matches 28 run return run function village_life:manage/apply
execute if score #act vl matches 40 run return run function village_life:trades/buy_0
execute if score #act vl matches 300 run return run function village_life:trades/buy_0
execute if score #act vl matches 400 run return run function village_life:trades/buy_0
execute if score #act vl matches 41 run return run function village_life:trades/buy_1
execute if score #act vl matches 301 run return run function village_life:trades/buy_1
execute if score #act vl matches 401 run return run function village_life:trades/buy_1
execute if score #act vl matches 42 run return run function village_life:trades/buy_2
execute if score #act vl matches 302 run return run function village_life:trades/buy_2
execute if score #act vl matches 402 run return run function village_life:trades/buy_2
execute if score #act vl matches 43 run return run function village_life:trades/buy_3
execute if score #act vl matches 303 run return run function village_life:trades/buy_3
execute if score #act vl matches 403 run return run function village_life:trades/buy_3
execute if score #act vl matches 44 run return run function village_life:trades/buy_4
execute if score #act vl matches 304 run return run function village_life:trades/buy_4
execute if score #act vl matches 404 run return run function village_life:trades/buy_4
execute if score #act vl matches 45 run return run function village_life:trades/buy_5
execute if score #act vl matches 305 run return run function village_life:trades/buy_5
execute if score #act vl matches 405 run return run function village_life:trades/buy_5
execute if score #act vl matches 46 run return run function village_life:trades/buy_6
execute if score #act vl matches 306 run return run function village_life:trades/buy_6
execute if score #act vl matches 406 run return run function village_life:trades/buy_6
execute if score #act vl matches 47 run return run function village_life:trades/buy_7
execute if score #act vl matches 307 run return run function village_life:trades/buy_7
execute if score #act vl matches 407 run return run function village_life:trades/buy_7
execute if score #act vl matches 48 run return run function village_life:trades/buy_8
execute if score #act vl matches 308 run return run function village_life:trades/buy_8
execute if score #act vl matches 408 run return run function village_life:trades/buy_8
execute if score #act vl matches 49 run return run function village_life:trades/buy_9
execute if score #act vl matches 309 run return run function village_life:trades/buy_9
execute if score #act vl matches 409 run return run function village_life:trades/buy_9
execute if score #act vl matches 50 run return run function village_life:trades/buy_10
execute if score #act vl matches 310 run return run function village_life:trades/buy_10
execute if score #act vl matches 410 run return run function village_life:trades/buy_10
execute if score #act vl matches 51 run return run function village_life:trades/buy_11
execute if score #act vl matches 311 run return run function village_life:trades/buy_11
execute if score #act vl matches 411 run return run function village_life:trades/buy_11
execute if score #act vl matches 8 run return run function village_life:panel/open
