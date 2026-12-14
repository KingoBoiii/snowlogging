# Hit the top surface of a 1-layer snow (bottom 0.125 of the block)
execute if block ~ ~ ~ minecraft:snow[layers=1] positioned ~ ~-0.13 ~ unless block ~ ~ ~ minecraft:snow positioned ~ ~0.13 ~ align xyz run return run summon marker ~ ~ ~ {Tags:["snowlog.pending"]}
execute unless block ~ ~ ~ #snowlog:ray_pass run return fail
scoreboard players remove #steps snowlog.t 1
execute if score #steps snowlog.t matches 1.. positioned ^ ^ ^0.1 run function snowlog:ray/pending_step
