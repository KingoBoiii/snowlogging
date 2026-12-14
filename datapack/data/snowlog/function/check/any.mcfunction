# 1 = bottom slab, 2 = bottom stairs, 3 = fence; fails if it can't take snow
execute if block ~ ~ ~ #minecraft:slabs[type=bottom] if block ~ ~1 ~ #minecraft:air positioned ~ ~1 ~ unless entity @e[type=block_display,tag=snowlog.top,distance=..0.01] run return 1
execute if block ~ ~ ~ #minecraft:stairs[half=bottom] if block ~ ~1 ~ #minecraft:air positioned ~ ~1 ~ unless entity @e[type=block_display,tag=snowlog.top,distance=..0.01] run return 2
execute if block ~ ~ ~ #snowlog:base unless block ~ ~-1 ~ #snowlog:no_ground unless entity @e[type=block_display,tag=snowlog.fence,distance=..0.01] run return 3
return fail
