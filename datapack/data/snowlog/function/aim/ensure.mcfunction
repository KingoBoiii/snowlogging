# Keep one clickable box on the aimed block (stable, so the click isn't lost)
tag @e[type=interaction,tag=snowlog.place,distance=..0.01] add snowlog.keep
execute if entity @e[type=interaction,tag=snowlog.place,distance=..0.01] run return 1
$summon interaction ~ ~ ~ {Tags:["snowlog.place","snowlog.keep"],width:1.0f,height:$(h)f,response:1b}
