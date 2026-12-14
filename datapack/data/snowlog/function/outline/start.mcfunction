# Same reach as clicking an entity: 3 blocks, 5 in creative
scoreboard players set #steps snowlog.t 60
execute if entity @s[gamemode=creative] run scoreboard players set #steps snowlog.t 100
execute anchored eyes positioned ^ ^ ^ run function snowlog:outline/step
