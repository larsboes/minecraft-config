scoreboard players set #period vl 3
scoreboard players operation #period_n vl = #today vl
scoreboard players operation #period_n vl /= #period vl
scoreboard players operation #rem vl = #today vl
scoreboard players operation #rem vl %= #period vl
scoreboard players operation #refresh vl = #period vl
scoreboard players operation #refresh vl -= #rem vl
execute if score #level vl matches 1 run scoreboard players set #cycle vl 1
execute if score #level vl matches 2 run scoreboard players set #cycle vl 4
execute if score #level vl matches 3 run scoreboard players set #cycle vl 6
execute if score #level vl matches 4 run scoreboard players set #cycle vl 7
execute if score #level vl matches 5 run scoreboard players set #cycle vl 8
execute if score #level vl matches 6 run scoreboard players set #cycle vl 9
scoreboard players operation #period_n vl %= #cycle vl
scoreboard players set #t0 vl -1
execute if score #level vl matches 1.. run function village_life:trades/count_0
scoreboard players set #t1 vl -1
execute if score #level vl matches 1.. run function village_life:trades/count_1
scoreboard players set #t2 vl -1
execute if score #level vl matches 1.. run function village_life:trades/count_2
scoreboard players set #t3 vl -1
execute if score #level vl matches 2 if score #period_n vl matches 0 run function village_life:trades/count_3
execute if score #level vl matches 2 if score #period_n vl matches 3 run function village_life:trades/count_3
execute if score #level vl matches 3 if score #period_n vl matches 0 run function village_life:trades/count_3
execute if score #level vl matches 3 if score #period_n vl matches 5 run function village_life:trades/count_3
execute if score #level vl matches 4 if score #period_n vl matches 0 run function village_life:trades/count_3
execute if score #level vl matches 4 if score #period_n vl matches 6 run function village_life:trades/count_3
execute if score #level vl matches 5 if score #period_n vl matches 0 run function village_life:trades/count_3
execute if score #level vl matches 5 if score #period_n vl matches 7 run function village_life:trades/count_3
execute if score #level vl matches 6 if score #period_n vl matches 0 run function village_life:trades/count_3
execute if score #level vl matches 6 if score #period_n vl matches 8 run function village_life:trades/count_3
scoreboard players set #t4 vl -1
execute if score #level vl matches 2 if score #period_n vl matches 0 run function village_life:trades/count_4
execute if score #level vl matches 2 if score #period_n vl matches 1 run function village_life:trades/count_4
execute if score #level vl matches 3 if score #period_n vl matches 0 run function village_life:trades/count_4
execute if score #level vl matches 3 if score #period_n vl matches 1 run function village_life:trades/count_4
execute if score #level vl matches 4 if score #period_n vl matches 0 run function village_life:trades/count_4
execute if score #level vl matches 4 if score #period_n vl matches 1 run function village_life:trades/count_4
execute if score #level vl matches 5 if score #period_n vl matches 0 run function village_life:trades/count_4
execute if score #level vl matches 5 if score #period_n vl matches 1 run function village_life:trades/count_4
execute if score #level vl matches 6 if score #period_n vl matches 0 run function village_life:trades/count_4
execute if score #level vl matches 6 if score #period_n vl matches 1 run function village_life:trades/count_4
scoreboard players set #t5 vl -1
execute if score #level vl matches 2 if score #period_n vl matches 1 run function village_life:trades/count_5
execute if score #level vl matches 2 if score #period_n vl matches 2 run function village_life:trades/count_5
execute if score #level vl matches 3 if score #period_n vl matches 1 run function village_life:trades/count_5
execute if score #level vl matches 3 if score #period_n vl matches 2 run function village_life:trades/count_5
execute if score #level vl matches 4 if score #period_n vl matches 1 run function village_life:trades/count_5
execute if score #level vl matches 4 if score #period_n vl matches 2 run function village_life:trades/count_5
execute if score #level vl matches 5 if score #period_n vl matches 1 run function village_life:trades/count_5
execute if score #level vl matches 5 if score #period_n vl matches 2 run function village_life:trades/count_5
execute if score #level vl matches 6 if score #period_n vl matches 1 run function village_life:trades/count_5
execute if score #level vl matches 6 if score #period_n vl matches 2 run function village_life:trades/count_5
scoreboard players set #t6 vl -1
execute if score #level vl matches 2 if score #period_n vl matches 2 run function village_life:trades/count_6
execute if score #level vl matches 2 if score #period_n vl matches 3 run function village_life:trades/count_6
execute if score #level vl matches 3 if score #period_n vl matches 2 run function village_life:trades/count_6
execute if score #level vl matches 3 if score #period_n vl matches 3 run function village_life:trades/count_6
execute if score #level vl matches 4 if score #period_n vl matches 2 run function village_life:trades/count_6
execute if score #level vl matches 4 if score #period_n vl matches 3 run function village_life:trades/count_6
execute if score #level vl matches 5 if score #period_n vl matches 2 run function village_life:trades/count_6
execute if score #level vl matches 5 if score #period_n vl matches 3 run function village_life:trades/count_6
execute if score #level vl matches 6 if score #period_n vl matches 2 run function village_life:trades/count_6
execute if score #level vl matches 6 if score #period_n vl matches 3 run function village_life:trades/count_6
scoreboard players set #t7 vl -1
execute if score #level vl matches 3 if score #period_n vl matches 3 run function village_life:trades/count_7
execute if score #level vl matches 3 if score #period_n vl matches 4 run function village_life:trades/count_7
execute if score #level vl matches 4 if score #period_n vl matches 3 run function village_life:trades/count_7
execute if score #level vl matches 4 if score #period_n vl matches 4 run function village_life:trades/count_7
execute if score #level vl matches 5 if score #period_n vl matches 3 run function village_life:trades/count_7
execute if score #level vl matches 5 if score #period_n vl matches 4 run function village_life:trades/count_7
execute if score #level vl matches 6 if score #period_n vl matches 3 run function village_life:trades/count_7
execute if score #level vl matches 6 if score #period_n vl matches 4 run function village_life:trades/count_7
scoreboard players set #t8 vl -1
execute if score #level vl matches 3 if score #period_n vl matches 4 run function village_life:trades/count_8
execute if score #level vl matches 3 if score #period_n vl matches 5 run function village_life:trades/count_8
execute if score #level vl matches 4 if score #period_n vl matches 4 run function village_life:trades/count_8
execute if score #level vl matches 4 if score #period_n vl matches 5 run function village_life:trades/count_8
execute if score #level vl matches 5 if score #period_n vl matches 4 run function village_life:trades/count_8
execute if score #level vl matches 5 if score #period_n vl matches 5 run function village_life:trades/count_8
execute if score #level vl matches 6 if score #period_n vl matches 4 run function village_life:trades/count_8
execute if score #level vl matches 6 if score #period_n vl matches 5 run function village_life:trades/count_8
scoreboard players set #t9 vl -1
execute if score #level vl matches 4 if score #period_n vl matches 5 run function village_life:trades/count_9
execute if score #level vl matches 4 if score #period_n vl matches 6 run function village_life:trades/count_9
execute if score #level vl matches 5 if score #period_n vl matches 5 run function village_life:trades/count_9
execute if score #level vl matches 5 if score #period_n vl matches 6 run function village_life:trades/count_9
execute if score #level vl matches 6 if score #period_n vl matches 5 run function village_life:trades/count_9
execute if score #level vl matches 6 if score #period_n vl matches 6 run function village_life:trades/count_9
scoreboard players set #t10 vl -1
execute if score #level vl matches 5 if score #period_n vl matches 6 run function village_life:trades/count_10
execute if score #level vl matches 5 if score #period_n vl matches 7 run function village_life:trades/count_10
execute if score #level vl matches 6 if score #period_n vl matches 6 run function village_life:trades/count_10
execute if score #level vl matches 6 if score #period_n vl matches 7 run function village_life:trades/count_10
scoreboard players set #t11 vl -1
execute if score #level vl matches 6 if score #period_n vl matches 7 run function village_life:trades/count_11
execute if score #level vl matches 6 if score #period_n vl matches 8 run function village_life:trades/count_11
