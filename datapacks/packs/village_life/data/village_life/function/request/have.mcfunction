scoreboard players set #have vl 0
scoreboard players set #stock vl 0
execute if score #req vl matches 1 run function village_life:request/count/1
execute if score #req vl matches 2 run function village_life:request/count/2
execute if score #req vl matches 3 run function village_life:request/count/3
execute if score #req vl matches 4 run function village_life:request/count/4
execute if score #req vl matches 5 run function village_life:request/count/5
execute if score #req vl matches 6 run function village_life:request/count/6
execute if score #req vl matches 7 run function village_life:request/count/7
execute if score #req vl matches 8 run function village_life:request/count/8
execute if score #req vl matches 9 run function village_life:request/count/9
execute if score #req vl matches 10 run function village_life:request/count/10
execute if score #req vl matches 11 run function village_life:request/count/11
execute if score #req vl matches 12 run function village_life:request/count/12
execute if score #req vl matches 13 run function village_life:request/count/13
execute if score #req vl matches 14 run function village_life:request/count/14
execute if score #req vl matches 15 run function village_life:request/count/15
execute if score #req vl matches 16 run function village_life:request/count/16
execute if score #req vl matches 17 run function village_life:request/count/17
execute if score #req vl matches 18 run function village_life:request/count/18
scoreboard players operation #have vl += #stock vl
