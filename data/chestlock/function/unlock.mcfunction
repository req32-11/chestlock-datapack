execute if data storage chestlock:state {hit:1b} run data remove storage chestlock:state hit
execute at @s run function chestlock:scan_unlock
execute unless data storage chestlock:state {hit:1b} run title @s actionbar [{"text":"[操作失败] ","color":"red"},{"text":"周围 3 格内没找到容器，请靠近箱子再试","color":"white"}]
