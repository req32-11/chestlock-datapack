execute unless block ~ ~ ~ #chestlock:lockable run return 0
execute if data storage chestlock:state {hit:1b} run return 0
data modify storage chestlock:state hit set value 1b
execute unless data block ~ ~ ~ Lock run return run title @s actionbar "[没锁] 这个箱子没有设置密码"
data modify storage chestlock:state lock set from block ~ ~ ~ Lock
title @s actionbar {"text":"[已锁] 密码：","color":"gray","extra":[{"nbt":"lock","storage":"chestlock:state","color":"gold"}]}
