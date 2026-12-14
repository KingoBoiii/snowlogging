execute unless block ~ ~ ~ #snowlog:ray_pass align xyz run return run function snowlog:aim/hit
scoreboard players remove #steps snowlog.t 1
execute if score #steps snowlog.t matches 1.. positioned ^ ^ ^0.1 run function snowlog:aim/step
