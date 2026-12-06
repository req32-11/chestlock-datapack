$data modify block ~$(dx) ~$(dy) ~$(dz) lock set value {items:["minecraft:paper"]}
$data modify block ~$(dx) ~$(dy) ~$(dz) lock.components."minecraft:custom_name" set from storage chestlock:pwd name
data modify storage chestlock:state hit set value 1b
