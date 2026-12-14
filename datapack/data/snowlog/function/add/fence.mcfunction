execute if entity @e[type=block_display,tag=snowlog.fence,distance=..0.01] run return fail
summon block_display ~ ~ ~ {Tags:["snowlog.snow","snowlog.v5","snowlog.fence"],block_state:"minecraft:snow",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
function snowlog:add/hitbox_fence
return 1
