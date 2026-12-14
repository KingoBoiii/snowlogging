# As a snow hitbox, at its bottom centre: vanilla snow break particles
execute store result score #h snowlog.t run data get entity @s height 100
execute if score #h snowlog.t matches 50.. run return run particle minecraft:block{block_state:"minecraft:snow"} ~ ~0.35 ~ 0.25 0.2 0.25 0 40
particle minecraft:block{block_state:"minecraft:snow"} ~ ~0.07 ~ 0.25 0.03 0.25 0 30
