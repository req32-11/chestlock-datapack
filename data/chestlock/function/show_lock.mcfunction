$data modify storage chestlock:state lock set from block ~$(dx) ~$(dy) ~$(dz) Lock
title @s actionbar {"text":"[已锁] 密码：","color":"gray","extra":[{"nbt":"lock","storage":"chestlock:state","color":"gold"}]}
