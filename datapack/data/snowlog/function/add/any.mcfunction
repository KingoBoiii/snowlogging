execute if block ~ ~ ~ #minecraft:slabs[type=bottom] run return run function snowlog:add/slab
execute if block ~ ~ ~ #minecraft:stairs[half=bottom] run return run function snowlog:add/stairs
execute if block ~ ~ ~ #snowlog:base unless block ~ ~-1 ~ #snowlog:no_ground run return run function snowlog:add/fence
return fail
