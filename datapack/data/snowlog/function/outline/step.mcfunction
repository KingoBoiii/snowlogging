# Is this point inside a snow hitbox? (two volume checks = exact point test)
execute as @e[type=interaction,tag=snowlog.hit,dx=0,dy=0,dz=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0,dy=0,dz=0] at @s run return run function snowlog:outline/show
execute unless block ~ ~ ~ #snowlog:outline_pass run return fail
scoreboard players remove #steps snowlog.t 1
execute if score #steps snowlog.t matches 1.. positioned ^ ^ ^0.05 run function snowlog:outline/step
