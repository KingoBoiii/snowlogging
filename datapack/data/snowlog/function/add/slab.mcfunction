execute unless block ~ ~1 ~ #minecraft:air run return fail
execute positioned ~ ~1 ~ if entity @e[type=block_display,tag=snowlog.slab,distance=..0.01] run return fail
summon block_display ~ ~1 ~ {Tags:["snowlog.snow","snowlog.v5","snowlog.slab","snowlog.top"],block_state:"minecraft:snow",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.5f,0f],scale:[1f,1f,1f]}}
function snowlog:add/hitbox_slab
return 1
