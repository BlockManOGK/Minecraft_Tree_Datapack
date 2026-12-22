# Recompute which team log markers are connected to their heart.
$execute as @e[type=marker,tag=$(tree)_heart] at @s run function tree:.utils/marker_connectivity/start
