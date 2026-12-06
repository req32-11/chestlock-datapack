$data modify storage chestlock:dbg v set value "(无方块实体)"
$data modify storage chestlock:dbg v set from block ~ ~ ~ id
$execute if block ~ ~ ~ #chestlock:lockable run tellraw @s [{"text":"[$(i)] ","color":"gray"},{"nbt":"v","storage":"chestlock:dbg","color":"yellow"},{"text":"  标签✔ 认作容器","color":"green"}]
$execute unless block ~ ~ ~ #chestlock:lockable run tellraw @s [{"text":"[$(i)] ","color":"gray"},{"nbt":"v","storage":"chestlock:dbg","color":"yellow"},{"text":"  标签✘ 不认","color":"red"}]
