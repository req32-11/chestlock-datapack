data modify storage chestlock:state init set value 1b
data remove storage chestlock:state hit
data remove storage chestlock:state solid
data remove storage chestlock:state lock
data remove storage chestlock:state init
title @s actionbar [{"text":"[已重置] ","color":"green"},{"text":"内部状态已清空","color":"white"}]
