scoreboard players set #timer snowlog.t 0
# Snow on slabs/stairs sits one block up; it goes if the block below changes or the space gets filled
execute as @e[type=block_display,tag=snowlog.slab] at @s unless block ~ ~-1 ~ #minecraft:slabs[type=bottom] run kill @s
execute as @e[type=block_display,tag=snowlog.stairs_n] at @s unless block ~ ~-1 ~ #minecraft:stairs[half=bottom,facing=north] run kill @s
execute as @e[type=block_display,tag=snowlog.stairs_s] at @s unless block ~ ~-1 ~ #minecraft:stairs[half=bottom,facing=south] run kill @s
execute as @e[type=block_display,tag=snowlog.stairs_e] at @s unless block ~ ~-1 ~ #minecraft:stairs[half=bottom,facing=east] run kill @s
execute as @e[type=block_display,tag=snowlog.stairs_w] at @s unless block ~ ~-1 ~ #minecraft:stairs[half=bottom,facing=west] run kill @s
execute as @e[type=block_display,tag=snowlog.top] at @s unless block ~ ~ ~ #minecraft:air run kill @s
execute as @e[type=block_display,tag=snowlog.fence] at @s unless block ~ ~ ~ #snowlog:base run kill @s
# Hitboxes whose snow is gone
execute as @e[type=interaction,tag=snowlog.hit] at @s align xyz unless entity @e[type=block_display,tag=snowlog.fence,distance=..0.01] positioned ~ ~1 ~ unless entity @e[type=block_display,tag=snowlog.top,distance=..0.01] run kill @s
# Upgrade snow made by older versions: fix block_state and give it a hitbox
execute as @e[type=block_display,tag=snowlog.snow,tag=!snowlog.v5] run data modify entity @s block_state set value "minecraft:snow"
execute as @e[type=block_display,tag=snowlog.slab,tag=!snowlog.v5] at @s positioned ~ ~-1 ~ run function snowlog:add/hitbox_slab
execute as @e[type=block_display,tag=snowlog.stairs,tag=!snowlog.v5] at @s positioned ~ ~-1 ~ run function snowlog:add/hitbox_stairs
execute as @e[type=block_display,tag=snowlog.fence,tag=!snowlog.v5] at @s run function snowlog:add/hitbox_fence
execute as @e[type=block_display,tag=snowlog.snow,tag=!snowlog.v5] run function snowlog:migrate_flush
tag @e[type=block_display,tag=snowlog.snow,tag=!snowlog.v5] add snowlog.v5
