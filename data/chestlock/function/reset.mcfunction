data modify storage chestlock:state init set value 1b
data remove storage chestlock:state hit
data remove storage chestlock:state purged
data remove storage chestlock:state init
execute at @s run function chestlock:scan_purge
execute if data storage chestlock:state {purged:1b} run title @s actionbar [{"text":"[已删密码] ","color":"green"},{"text":"附近容器解锁了，现在能直接打开","color":"white"}]
execute unless data storage chestlock:state {purged:1b} run title @s actionbar [{"text":"[没有锁] ","color":"gray"},{"text":"附近 3 格内没有带密码的容器","color":"white"}]
data remove storage chestlock:state purged
