
execute unless block ~ ~ ~ minecraft:air:
    scoreboard players set count raycast 0
    execute if block ~ ~ ~ minecraft:oak_log as @e[type=minecraft:marker,tag=oak_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/oak/spread
    execute if block ~ ~ ~ minecraft:birch_log as @e[type=minecraft:marker,tag=birch_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/birch/spread
    execute if block ~ ~ ~ minecraft:dark_oak_log as @e[type=minecraft:marker,tag=dark_oak_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/dark_oak/spread
    execute if block ~ ~ ~ minecraft:acacia_log as @e[type=minecraft:marker,tag=acacia_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/acacia/spread
    execute if block ~ ~ ~ minecraft:spruce_log as @e[type=minecraft:marker,tag=spruce_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/spruce/spread
    execute if block ~ ~ ~ minecraft:jungle_log as @e[type=minecraft:marker,tag=jungle_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/jungle/spread

execute if block ~ ~ ~ minecraft:air run function tree:raycast/laser
