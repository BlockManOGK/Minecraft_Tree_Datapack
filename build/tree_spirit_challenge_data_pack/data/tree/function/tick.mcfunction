execute as @a[team=] at @s run function tree:player_start
execute as @a if score @s teams >= #1 numbers run function tree:.utils/teams/join_teams
execute as @a if score @s get_team_id >= #1 numbers at @s run function tree:.utils/teams/get_team_id
execute if score tps_Time Time > Set_tps Time run scoreboard players set tps_Time Time 0
execute if score tps_Time Time <= Set_tps Time run scoreboard players add tps_Time Time 1
execute as @a run function tree:ui/player/tick
execute as @e[tag=ui, type=chest_minecart] run function tree:ui/minecart/tick
execute as @a[team=oak] if score oak_log_break log_break matches 1 as @e[type=marker, tag=oak_marker_Fill] at @s unless block ~ ~ ~ oak_log run kill @s
execute as @e[type=marker, tag=oak_marker, tag=!oak_heart] at @s unless block ~ ~ ~ oak_log run kill @s
execute as @a[team=birch] if score birch_log_break log_break matches 1 as @e[type=marker, tag=birch_marker_Fill] at @s unless block ~ ~ ~ birch_log run kill @s
execute as @e[type=marker, tag=birch_marker, tag=!birch_heart] at @s unless block ~ ~ ~ birch_log run kill @s
execute as @a[team=dark_oak] if score dark_oak_log_break log_break matches 1 as @e[type=marker, tag=dark_oak_marker_Fill] at @s unless block ~ ~ ~ dark_oak_log run kill @s
execute as @e[type=marker, tag=dark_oak_marker, tag=!dark_oak_heart] at @s unless block ~ ~ ~ dark_oak_log run kill @s
execute as @a[team=acacia] if score acacia_log_break log_break matches 1 as @e[type=marker, tag=acacia_marker_Fill] at @s unless block ~ ~ ~ acacia_log run kill @s
execute as @e[type=marker, tag=acacia_marker, tag=!acacia_heart] at @s unless block ~ ~ ~ acacia_log run kill @s
execute as @a[team=spruce] if score spruce_log_break log_break matches 1 as @e[type=marker, tag=spruce_marker_Fill] at @s unless block ~ ~ ~ spruce_log run kill @s
execute as @e[type=marker, tag=spruce_marker, tag=!spruce_heart] at @s unless block ~ ~ ~ spruce_log run kill @s
execute as @a[team=jungle] if score jungle_log_break log_break matches 1 as @e[type=marker, tag=jungle_marker_Fill] at @s unless block ~ ~ ~ jungle_log run kill @s
execute as @e[type=marker, tag=jungle_marker, tag=!jungle_heart] at @s unless block ~ ~ ~ jungle_log run kill @s
