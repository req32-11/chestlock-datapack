execute at @s anchored eyes positioned ^ ^ ^0.5 run function chestlock:probe_where {i:"0.5"}
execute at @s anchored eyes positioned ^ ^ ^0.75 run function chestlock:probe_where {i:"0.75"}
execute at @s anchored eyes positioned ^ ^ ^1 run function chestlock:probe_where {i:"1"}
execute at @s anchored eyes positioned ^ ^ ^1.25 run function chestlock:probe_where {i:"1.25"}
execute at @s anchored eyes positioned ^ ^ ^1.5 run function chestlock:probe_where {i:"1.5"}
execute at @s anchored eyes positioned ^ ^ ^1.75 run function chestlock:probe_where {i:"1.75"}
execute at @s anchored eyes positioned ^ ^ ^2 run function chestlock:probe_where {i:"2"}
execute at @s anchored eyes positioned ^ ^ ^2.25 run function chestlock:probe_where {i:"2.25"}
execute at @s anchored eyes positioned ^ ^ ^2.5 run function chestlock:probe_where {i:"2.5"}
execute at @s anchored eyes positioned ^ ^ ^2.75 run function chestlock:probe_where {i:"2.75"}
tellraw @s [{"text":"—— 自检结束，重点看有没有 minecraft:chest ——","color":"gray"}]
