

execute as @e[type=marker,tag=acacia_marker_Fill,tag=E] at @s unless entity @e[type=marker,distance=...1,tag=acacia_heart] positioned ~1 ~ ~ unless entity @e[type=marker,distance=...3,tag=acacia_marker_Fill,tag=!W] run kill @s
execute as @e[type=marker,tag=acacia_marker_Fill,tag=W] at @s unless entity @e[type=marker,distance=...1,tag=acacia_heart] positioned ~-1 ~ ~ unless entity @e[type=marker,distance=...3,tag=acacia_marker_Fill,tag=!E] run kill @s
execute as @e[type=marker,tag=acacia_marker_Fill,tag=D] at @s unless entity @e[type=marker,distance=...1,tag=acacia_heart] positioned ~ ~1 ~ unless entity @e[type=marker,distance=...3,tag=acacia_marker_Fill,tag=!U] run kill @s
execute as @e[type=marker,tag=acacia_marker_Fill,tag=U] at @s unless entity @e[type=marker,distance=...1,tag=acacia_heart] positioned ~ ~-1 ~ unless entity @e[type=marker,distance=...3,tag=acacia_marker_Fill,tag=!D] run kill @s
execute as @e[type=marker,tag=acacia_marker_Fill,tag=S] at @s unless entity @e[type=marker,distance=...1,tag=acacia_heart] positioned ~ ~ ~1 unless entity @e[type=marker,distance=...3,tag=acacia_marker_Fill,tag=!N] run kill @s
execute as @e[type=marker,tag=acacia_marker_Fill,tag=N] at @s unless entity @e[type=marker,distance=...1,tag=acacia_heart] positioned ~ ~ ~-1 unless entity @e[type=marker,distance=...3,tag=acacia_marker_Fill,tag=!S] run kill @s

execute as @e[type=marker,tag=acacia_marker_Fill] at @s unless block ~ ~ ~ acacia_log run function tree:acacia/break/reconnect

execute as @e[type=marker,tag=acacia_marker_Fill] unless entity @e[type=marker,tag=acacia_marker,distance=...3] run summon marker ~ ~ ~ {Tags:["acacia_marker"]}