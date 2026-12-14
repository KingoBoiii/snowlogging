execute positioned ~0.5 ~ ~0.5 as @e[type=interaction,tag=snowlog.hit,distance=..0.6] at @s run function snowlog:fx/break
kill @e[type=block_display,tag=snowlog.fence,distance=..0.01]
execute positioned ~ ~1 ~ run kill @e[type=block_display,tag=snowlog.top,distance=..0.01]
execute positioned ~0.5 ~ ~0.5 run kill @e[type=interaction,tag=snowlog.hit,distance=..0.6]
