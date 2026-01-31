
$execute as @e[type=marker,tag=$(tree)_marker_Fill,tag=E] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~1 ~ ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker_Fill,tag=!W] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker_Fill,tag=W] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~-1 ~ ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker_Fill,tag=!E] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker_Fill,tag=D] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~1 ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker_Fill,tag=!U] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker_Fill,tag=U] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~-1 ~ unless entity @e[type=marker,distance=...3,tag=$(tree)_marker_Fill,tag=!D] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker_Fill,tag=S] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~ ~1 unless entity @e[type=marker,distance=...3,tag=$(tree)_marker_Fill,tag=!N] run kill @s
$execute as @e[type=marker,tag=$(tree)_marker_Fill,tag=N] at @s unless entity @e[type=marker,distance=...1,tag=$(tree)_heart] positioned ~ ~ ~-1 unless entity @e[type=marker,distance=...3,tag=$(tree)_marker_Fill,tag=!S] run kill @s

$execute as @e[type=marker,tag=$(tree)_marker_Fill] at @s unless block ~ ~ ~ $(tree)_log run function tree:reconnect {tree:$(tree)}

$execute as @e[type=marker,tag=$(tree)_marker_Fill] at @s unless entity @e[type=marker,tag=$(tree)_marker,distance=...3] run summon marker ~ ~ ~ {Tags:["$(tree)_marker"]}
$execute as @e[type=marker,tag=$(tree)_marker] at @s unless entity @e[type=marker,tag=$(tree)_heart,distance=...3] unless entity @e[type=marker,tag=$(tree)_marker_Fill,distance=...3] run kill @s