# Look for another marker in each direction when a marker is broken

#east
$execute positioned ~1 ~ ~ run tag @e[type=marker,tag=$(tree)_marker,distance=...4] remove DoneW
#west
$execute positioned ~-1 ~ ~ run tag @e[type=marker,tag=$(tree)_marker,distance=...4] remove DoneE
#up
$execute positioned ~ ~1 ~ run tag @e[type=marker,tag=$(tree)_marker,distance=...4] remove DoneD
#down
$execute positioned ~ ~-1 ~ run tag @e[type=marker,tag=$(tree)_marker,distance=...4] remove DoneU
#north
$execute positioned ~ ~ ~1 run tag @e[type=marker,tag=$(tree)_marker,distance=...4] remove DoneS
#south
$execute positioned ~ ~ ~-1 run tag @e[type=marker,tag=$(tree)_marker,distance=...4] remove DoneN

kill @s