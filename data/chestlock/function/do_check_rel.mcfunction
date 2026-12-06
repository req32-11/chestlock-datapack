data modify storage chestlock:state hit set value 1b
$execute if data block ~$(dx) ~$(dy) ~$(dz) Lock run function chestlock:show_lock {dx:"$(dx)",dy:"$(dy)",dz:"$(dz)"}
$execute unless data block ~$(dx) ~$(dy) ~$(dz) Lock run title @s actionbar "[没锁] 这个箱子没有设置密码"
