# As the hitbox, at its bottom centre
tag @e[type=block_display,tag=snowlog.outline,distance=..0.01] add snowlog.keep
execute if entity @e[type=block_display,tag=snowlog.outline,distance=..0.01] run return 1
execute store result score #h snowlog.t run data get entity @s height 100
execute if score #h snowlog.t matches 50.. run return run function snowlog:outline/tall
function snowlog:outline/short
