# 2 random columns per player per tick in a 49x49 area (~1 min per column on average)
execute store result storage snowlog:tmp x int 1 run random value -24..24
execute store result storage snowlog:tmp z int 1 run random value -24..24
function snowlog:snowfall/at with storage snowlog:tmp
execute store result storage snowlog:tmp x int 1 run random value -24..24
execute store result storage snowlog:tmp z int 1 run random value -24..24
function snowlog:snowfall/at with storage snowlog:tmp
