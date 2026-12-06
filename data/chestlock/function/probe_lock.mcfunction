$execute if block ~ ~ ~ #chestlock:lockable unless data storage chestlock:state {hit:1b} run function chestlock:do_lock {pwd:"$(pwd)"}
