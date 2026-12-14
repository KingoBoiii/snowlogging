execute store result score #k snowlog.t run function snowlog:check/any
execute if score #k snowlog.t matches 1 positioned ~0.5 ~ ~0.5 run return run function snowlog:aim/ensure {h:"0.6"}
execute if score #k snowlog.t matches 2 positioned ~0.5 ~ ~0.5 run return run function snowlog:aim/ensure {h:"1.0"}
execute if score #k snowlog.t matches 3 positioned ~0.5 ~ ~0.5 run return run function snowlog:aim/ensure {h:"1.5"}
