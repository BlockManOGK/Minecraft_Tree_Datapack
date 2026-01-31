execute as @e[type=marker, tag=oak_marker_Fill, tag=E] at @s unless block ~1 ~ ~ oak_log run setblock ~ ~ ~ air destroy
execute as @e[type=marker, tag=oak_marker_Fill, tag=W] at @s unless block ~-1 ~ ~ oak_log run setblock ~ ~ ~ air destroy
execute as @e[type=marker, tag=oak_marker_Fill, tag=D] at @s unless block ~ ~1 ~ oak_log run setblock ~ ~ ~ air destroy
execute as @e[type=marker, tag=oak_marker_Fill, tag=U] at @s unless block ~ ~-1 ~ oak_log run setblock ~ ~ ~ air destroy
execute as @e[type=marker, tag=oak_marker_Fill, tag=S] at @s unless block ~ ~ ~1 oak_log run setblock ~ ~ ~ air destroy
execute as @e[type=marker, tag=oak_marker_Fill, tag=N] at @s unless block ~ ~ ~-1 oak_log run setblock ~ ~ ~ air destroy
execute as @e[type=marker, tag=oak_marker_Fill] at @s unless block ~ ~ ~ oak_log run function tree:oak/break/reconnect
execute as @e[type=marker, tag=oak_marker_Fill] unless entity @e[type=marker, tag=oak_marker, distance=..0.4] run summon marker ~ ~ ~ {Tags: ["oak_marker"]}
