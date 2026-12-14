scoreboard players set #steps snowlog.t 55
execute if items entity @s weapon.mainhand minecraft:snow anchored eyes positioned ^ ^ ^ run return run function snowlog:manual/add_step
execute if items entity @s weapon.mainhand #minecraft:shovels anchored eyes positioned ^ ^ ^ run function snowlog:manual/remove_step
