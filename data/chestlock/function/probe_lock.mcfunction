$execute unless block ~ ~ ~ #chestlock:lockable run return 0
$execute if data storage chestlock:state {hit:1b} run return 0
$data merge block ~ ~ ~ {Lock:"$(pwd)"}
$data modify storage chestlock:state hit set value 1b
$data modify storage chestlock:state lock set value "$(pwd)"
$title @s actionbar [{"text":"[已上锁] ","color":"gray"},{"text":"$(pwd)","color":"gold"}]
