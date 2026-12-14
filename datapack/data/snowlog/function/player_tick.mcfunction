# Holding a fence/slab/stairs: remember the snow layer being aimed at
execute if items entity @s weapon.mainhand #snowlog:snowloggable run function snowlog:ray/pending_start
# Holding snow: put a clickable box on the slab/stairs/fence being aimed at
execute if items entity @s weapon.mainhand minecraft:snow run function snowlog:aim/start
# Sneak press (not hold)
execute if predicate snowlog:sneaking unless entity @s[tag=snowlog.sneak] run function snowlog:manual/sneak_start
tag @s[predicate=snowlog:sneaking] add snowlog.sneak
tag @s[predicate=!snowlog:sneaking] remove snowlog.sneak
# Outline on the snow you are looking at
execute if entity @e[type=interaction,tag=snowlog.hit,distance=..6] run function snowlog:outline/start
# Natural snowfall around the player
execute if score #snowfall snowlog.cfg matches 1 if predicate snowlog:raining run function snowlog:snowfall/sample
