advancement revoke @s only chestlock:unlock_on_use
data modify storage chestlock:state init set value 1b
data remove storage chestlock:state purged
data remove storage chestlock:state init
execute at @s run function chestlock:adv_unlock_scan
execute if data storage chestlock:state {purged:1b} run title @s actionbar [{"text":"[已解锁] ","color":"green"},{"text":"锁被撬开了，再点一下就能开箱","color":"white"}]
execute unless data storage chestlock:state {purged:1b} run title @s actionbar [{"text":"[没有锁] ","color":"gray"},{"text":"附近 3 格内没有上锁的容器","color":"white"}]
data remove storage chestlock:state purged
