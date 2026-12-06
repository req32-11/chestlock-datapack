$execute unless block ~ ~ ~ #chestlock:lockable run return 0
$data merge block ~ ~ ~ {Lock:"$(pwd)"}
$data modify storage chestlock:state lock set value "$(pwd)"
$title @s actionbar [{"text":"[已上锁] ","color":"gray"},{"text":"$(pwd)","color":"gold"}]
