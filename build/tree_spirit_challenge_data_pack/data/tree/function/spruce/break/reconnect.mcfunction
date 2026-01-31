execute positioned ~1 ~ ~ run tag @e[type=marker, tag=spruce_marker_Fill, distance=..0.4] remove DoneW
execute positioned ~-1 ~ ~ run tag @e[type=marker, tag=spruce_marker_Fill, distance=..0.4] remove DoneE
execute positioned ~ ~1 ~ run tag @e[type=marker, tag=spruce_marker_Fill, distance=..0.4] remove DoneD
execute positioned ~ ~-1 ~ run tag @e[type=marker, tag=spruce_marker_Fill, distance=..0.4] remove DoneU
execute positioned ~ ~ ~1 run tag @e[type=marker, tag=spruce_marker_Fill, distance=..0.4] remove DoneS
execute positioned ~ ~ ~-1 run tag @e[type=marker, tag=spruce_marker_Fill, distance=..0.4] remove DoneN
kill @s
