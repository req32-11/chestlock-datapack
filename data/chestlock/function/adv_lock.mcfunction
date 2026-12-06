advancement revoke @s only chestlock:lock_on_use
data modify storage chestlock:state init set value 1b
data remove storage chestlock:state hit
data remove storage chestlock:state init
data modify storage chestlock:pwd slot set from entity @s SelectedItemSlot
function chestlock:adv_read_pwd with storage chestlock:pwd
execute if data storage chestlock:pwd name run function chestlock:adv_scan
execute if data storage chestlock:pwd name unless data storage chestlock:state {hit:1b} run title @s actionbar [{"text":"[没锁上] ","color":"red"},{"text":"附近 3 格内没有能锁的容器","color":"white"}]
execute if data storage chestlock:pwd name if data storage chestlock:state {hit:1b} run title @s actionbar [{"text":"[已上锁] 密码 = ","color":"green"},{"storage":"chestlock:pwd","nbt":"name"},{"text":"，拿同名的纸来开","color":"white"}]
execute unless data storage chestlock:pwd name run title @s actionbar [{"text":"[锁不上] ","color":"red"},{"text":"没读到铁锭名字，先给铁锭改名（铁砧）","color":"white"}]
data remove storage chestlock:state hit
