execute store result score #ok snowlog.t run function snowlog:add/any
execute unless score #ok snowlog.t matches 1 run return fail
playsound minecraft:block.snow.place block @a ~0.5 ~0.5 ~0.5
execute unless entity @s[gamemode=creative] run item modify entity @s weapon.mainhand snowlog:consume_one
