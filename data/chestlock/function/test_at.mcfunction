$data modify storage chestlock:dbg v set value "(无方块实体id)"
$data modify storage chestlock:dbg v set from block ~$(dx) ~$(dy) ~$(dz) id
$tellraw @s [{"text":"[容器] ","color":"green"},{"text":"偏移 $(dx) $(dy) $(dz)  ","color":"gray"},{"nbt":"v","storage":"chestlock:dbg","color":"yellow"}]
