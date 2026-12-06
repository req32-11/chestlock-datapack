data modify storage chestlock:state hit set value 1b
execute if data block ~ ~ ~ Lock run function chestlock:show_lock
execute unless data block ~ ~ ~ Lock run title @s actionbar "[没锁] 这个箱子没有设置密码"
