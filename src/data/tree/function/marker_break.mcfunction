# Deletes any marker that is not connected to the heart marker.


$execute as @e[type=marker,tag=$(tree)_marker,tag=E] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~1 ~ ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker,tag=!W] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker,tag=W] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~-1 ~ ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker,tag=!E] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker,tag=D] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~1 ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker,tag=!U] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker,tag=U] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~-1 ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker,tag=!D] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker,tag=S] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~ ~1 unless entity @e[type=marker,distance=...3,tag=$(tree)_marker,tag=!N] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker,tag=N] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~ ~-1 unless entity @e[type=marker,distance=...3,tag=$(tree)_marker,tag=!S] run kill @s

$execute as @e[type=marker,tag=$(tree)_marker] at @s unless block ~ ~ ~ #tree:$(tree)_flood_fill run function tree:reconnect {tree:$(tree)}

$execute as @e[type=marker,tag=$(tree)_marker] at @s unless entity @e[type=marker,tag=$(tree)_marker,distance=...3] run summon marker ~ ~ ~ {Tags:["$(tree)_marker"]}
$execute as @e[type=marker,tag=$(tree)_marker] at @s unless entity @e[type=marker,tag=$(tree)_heart,distance=...3] unless entity @e[type=marker,tag=$(tree)_marker,distance=...3] run kill @s