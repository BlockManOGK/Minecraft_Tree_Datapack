execute as @s run function tree:ui/player/close
team join dark_oak @s
scoreboard players reset @s teams
scoreboard players enable @s teams


execute as @s at @e[type=marker,tag=dark_oak_heart,limit=1] positioned ~ ~1 ~ run tp @s ~ ~ ~
say tp

align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
fill ~ ~1 ~ ~ ~2 ~ air destroy
spawnpoint @s ~ ~ ~
