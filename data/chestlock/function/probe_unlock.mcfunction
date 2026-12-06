execute unless block ~ ~ ~ #chestlock:lockable run return 0
execute if data storage chestlock:state {hit:1b} run return 0
data modify storage chestlock:state hit set value 1b
execute unless data block ~ ~ ~ Lock run return run title @s actionbar "[没锁] 这个箱子本来就没锁"
data remove block ~ ~ ~ Lock
title @s actionbar "[已解锁] 这个箱子现在能直接开了"
