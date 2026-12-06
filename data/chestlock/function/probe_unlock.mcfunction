execute unless block ~ ~ ~ #chestlock:lockable run return 0
execute if data storage chestlock:state {hit:1b} run return 0
execute unless data block ~ ~ ~ Lock run return 0
data remove block ~ ~ ~ Lock
data modify storage chestlock:state hit set value 1b
title @s actionbar "[已解锁] 这个箱子现在能直接开了"
