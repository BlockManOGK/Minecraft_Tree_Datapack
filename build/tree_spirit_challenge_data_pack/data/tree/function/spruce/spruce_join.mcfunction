execute as @s run function tree:ui/player/close
team join spruce @s
scoreboard players enable @s get_team_id
clear @s
execute at @e[type=marker, tag=spruce_heart, limit=1] positioned ~ ~1 ~ run tp @s ~ ~ ~
execute align xyz positioned ~0.5 ~ ~0.5 run tp @s ~ ~1 ~
fill ~ ~1 ~ ~ ~2 ~ air destroy
spawnpoint @s ~ ~ ~
