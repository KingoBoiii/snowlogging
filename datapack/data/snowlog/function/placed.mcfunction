advancement revoke @s only snowlog:placed
execute as @e[type=marker,tag=snowlog.pending,distance=..8] at @s run function snowlog:placed_at
