# Older snow sat 0.001 too high, which showed a seam next to real snow
execute store result score #y snowlog.t run data get entity @s transformation.translation[1] 1000
execute if score #y snowlog.t matches -499 run data modify entity @s transformation.translation[1] set value -0.5f
execute if score #y snowlog.t matches 1 run data modify entity @s transformation.translation[1] set value 0f
