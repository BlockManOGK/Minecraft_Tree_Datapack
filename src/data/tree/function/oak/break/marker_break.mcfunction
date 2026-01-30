
execute as @e[type=marker,tag=oak_marker_Fill,tag=E] at @s unless entity @e[type=marker,distance=...1,tag=oak_heart] positioned ~1 ~ ~ unless entity @e[type=marker,distance=...3,tag=oak_marker_Fill,tag=!W] run kill @s
execute as @e[type=marker,tag=oak_marker_Fill,tag=W] at @s unless entity @e[type=marker,distance=...1,tag=oak_heart] positioned ~-1 ~ ~ unless entity @e[type=marker,distance=...3,tag=oak_marker_Fill,tag=!E] run kill @s
execute as @e[type=marker,tag=oak_marker_Fill,tag=D] at @s unless entity @e[type=marker,distance=...1,tag=oak_heart] positioned ~ ~1 ~ unless entity @e[type=marker,distance=...3,tag=oak_marker_Fill,tag=!U] run kill @s
execute as @e[type=marker,tag=oak_marker_Fill,tag=U] at @s unless entity @e[type=marker,distance=...1,tag=oak_heart] positioned ~ ~-1 ~ unless entity @e[type=marker,distance=...3,tag=oak_marker_Fill,tag=!D] run kill @s
execute as @e[type=marker,tag=oak_marker_Fill,tag=S] at @s unless entity @e[type=marker,distance=...1,tag=oak_heart] positioned ~ ~ ~1 unless entity @e[type=marker,distance=...3,tag=oak_marker_Fill,tag=!N] run kill @s
execute as @e[type=marker,tag=oak_marker_Fill,tag=N] at @s unless entity @e[type=marker,distance=...1,tag=oak_heart] positioned ~ ~ ~-1 unless entity @e[type=marker,distance=...3,tag=oak_marker_Fill,tag=!S] run kill @s

execute as @e[type=marker,tag=oak_marker_Fill] at @s unless block ~ ~ ~ oak_log run function tree:oak/break/reconnect

execute as @e[type=marker,tag=oak_marker_Fill] at @s unless entity @e[type=marker,tag=oak_marker,distance=...3] run summon marker ~ ~ ~ {Tags:["oak_marker"]}
execute as @e[type=marker,tag=oak_marker] at @s unless entity @e[type=marker,tag=oak_heart,distance=...3] unless entity @e[type=marker,tag=oak_marker_Fill,distance=...3] run kill @s