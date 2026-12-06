execute if data storage chestlock:state {solid:1b} run return 0
execute if block ~ ~ ~ #chestlock:lockable run return 0
execute if block ~ ~ ~ minecraft:air run return 0
execute if block ~ ~ ~ minecraft:cave_air run return 0
execute if block ~ ~ ~ minecraft:void_air run return 0
data modify storage chestlock:state solid set value 1b
