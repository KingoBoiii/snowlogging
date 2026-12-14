scoreboard players set #a snowlog.t 0
scoreboard players set #b snowlog.t 0
execute store result score #a snowlog.t if entity @e[type=block_display,tag=snowlog.fence,distance=..0.01]
execute positioned ~ ~1 ~ store result score #b snowlog.t if entity @e[type=block_display,tag=snowlog.top,distance=..0.01]
scoreboard players operation #a snowlog.t += #b snowlog.t
execute unless score #a snowlog.t matches 1.. run return fail
function snowlog:remove_here
playsound minecraft:block.snow.break block @a ~0.5 ~0.5 ~0.5
execute at @s run summon item ~ ~0.5 ~ {Item:{id:"minecraft:snowball",count:1},PickupDelay:0s}
