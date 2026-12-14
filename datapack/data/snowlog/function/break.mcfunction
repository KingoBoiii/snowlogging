playsound minecraft:block.snow.break block @a ~0.5 ~0.5 ~0.5
# Like real snow: only drops a snowball when broken with a shovel
execute as @p[gamemode=!creative,distance=..8] if items entity @s weapon.mainhand #minecraft:shovels run summon item ~0.5 ~0.6 ~0.5 {Item:{id:"minecraft:snowball",count:1}}
function snowlog:remove_here
