execute if data storage chestlock:state {hit:1b} run data remove storage chestlock:state hit
execute at @s anchored eyes positioned ^ ^ ^1 run function chestlock:probe_check
execute at @s anchored eyes positioned ^ ^ ^1.5 run function chestlock:probe_check
execute at @s anchored eyes positioned ^ ^ ^2 run function chestlock:probe_check
execute at @s anchored eyes positioned ^ ^ ^2.5 run function chestlock:probe_check
execute at @s anchored eyes positioned ^ ^ ^2.75 run function chestlock:probe_check
execute unless data storage chestlock:state {hit:1b} run title @s actionbar [{"text":"[查看失败] ","color":"red"},{"text":"距离过远，请靠近箱子再试","color":"white"}]
