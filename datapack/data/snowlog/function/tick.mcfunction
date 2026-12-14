# Markers from last tick are only valid until the next tick
kill @e[type=marker,tag=snowlog.pending]
# Right-clicked with snow
execute as @e[type=interaction,tag=snowlog.place] if data entity @s interaction at @s align xyz run function snowlog:aim/click
execute as @a[gamemode=!spectator] at @s run function snowlog:player_tick
# Remove click boxes nobody is aiming at anymore
kill @e[type=interaction,tag=snowlog.place,tag=!snowlog.keep]
kill @e[type=block_display,tag=snowlog.outline,tag=!snowlog.keep]
tag @e[tag=snowlog.keep] remove snowlog.keep
# Snow that got punched
execute as @e[type=interaction,tag=snowlog.hit] if data entity @s attack at @s align xyz run function snowlog:break
scoreboard players add #timer snowlog.t 1
execute if score #timer snowlog.t matches 10.. run function snowlog:validate
