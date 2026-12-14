scoreboard objectives add snowlog.t dummy
scoreboard objectives add snowlog.cfg dummy
# Natural snowfall on stairs/slabs/fences: 1 = on, 0 = off
execute unless score #snowfall snowlog.cfg matches 0..1 run scoreboard players set #snowfall snowlog.cfg 1
