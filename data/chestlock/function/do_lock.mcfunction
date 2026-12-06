$data merge block ~ ~ ~ {Lock:"$(pwd)"}
$data modify storage chestlock:state hit set value 1b
$data modify storage chestlock:state lock set value "$(pwd)"
$title @s actionbar [{"text":"[已上锁] ","color":"gray"},{"text":"$(pwd)","color":"gold"}]
