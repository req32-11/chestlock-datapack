$data merge block ~$(dx) ~$(dy) ~$(dz) {lock:{items:["minecraft:paper"],components:{"minecraft:custom_name":"$(pwd)"}}}
data modify storage chestlock:state hit set value 1b
$execute if data block ~$(dx) ~$(dy) ~$(dz) lock run title @s actionbar [{"text":"[已上锁] ","color":"green"},{"text":"密码 $(pwd)","color":"gold"}]
$execute unless data block ~$(dx) ~$(dy) ~$(dz) lock run title @s actionbar [{"text":"[写入被拒] ","color":"red"},{"text":"服务端没接受 lock 字段","color":"white"}]
