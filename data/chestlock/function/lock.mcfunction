execute if data storage chestlock:state {hit:1b} run data remove storage chestlock:state hit
$execute at @s anchored eyes positioned ^ ^ ^1 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^1.5 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^2 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^2.5 run function chestlock:probe_lock {pwd:"$(pwd)"}
$execute at @s anchored eyes positioned ^ ^ ^2.75 run function chestlock:probe_lock {pwd:"$(pwd)"}
execute unless data storage chestlock:state {hit:1b} run function chestlock:diagnose
execute unless data storage chestlock:state {hit:1b} if data storage chestlock:state {solid:1b} run title @s actionbar [{"text":"[上锁失败] ","color":"red"},{"text":"准星对着的不是容器方块，无效","color":"white"}]
execute unless data storage chestlock:state {hit:1b} unless data storage chestlock:state {solid:1b} run title @s actionbar [{"text":"[上锁失败] ","color":"red"},{"text":"距离过远或没对准箱子，请靠近再试","color":"white"}]
