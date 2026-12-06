execute if data storage chestlock:state {hit:1b} run data remove storage chestlock:state hit
$execute at @s anchored eyes positioned ^ ^ ^1 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^1.5 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^2 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^2.5 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^2.75 run function chestlock:probe_lock {pwd:"$(pwd)"}
execute unless data storage chestlock:state {hit:1b} run title @s actionbar [{"text":"[上锁失败] ","color":"red"},{"text":"距离过远，请靠近箱子再试","color":"white"}]
