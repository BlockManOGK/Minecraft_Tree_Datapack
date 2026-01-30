#east
execute positioned ~1 ~ ~ run tag @e[type=marker,tag=dark_oak_marker_Fill,distance=...4] remove DoneW
#west
execute positioned ~-1 ~ ~ run tag @e[type=marker,tag=dark_oak_marker_Fill,distance=...4] remove DoneE
#up
execute positioned ~ ~1 ~ run tag @e[type=marker,tag=dark_oak_marker_Fill,distance=...4] remove DoneD
#down
execute positioned ~ ~-1 ~ run tag @e[type=marker,tag=dark_oak_marker_Fill,distance=...4] remove DoneU
#north
execute positioned ~ ~ ~1 run tag @e[type=marker,tag=dark_oak_marker_Fill,distance=...4] remove DoneS
#south
execute positioned ~ ~ ~-1 run tag @e[type=marker,tag=dark_oak_marker_Fill,distance=...4] remove DoneN

kill @s