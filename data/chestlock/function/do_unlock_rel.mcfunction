data modify storage chestlock:state hit set value 1b
$execute if data block ~$(dx) ~$(dy) ~$(dz) Lock run function chestlock:do_unlock_real {dx:"$(dx)",dy:"$(dy)",dz:"$(dz)"}
$execute unless data block ~$(dx) ~$(dy) ~$(dz) Lock run title @s actionbar "[没锁] 这个箱子本来就没锁"
