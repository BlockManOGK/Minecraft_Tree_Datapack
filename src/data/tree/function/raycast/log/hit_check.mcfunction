
execute unless block ~ ~ ~ minecraft:air:
    execute if score @s treeTeam matches 1..:
        if block ~ ~ ~ #minecraft:logs align xyz positioned ~.5 ~.5 ~.5 run summon minecraft:marker ~ ~ ~ {Tags:["tree_save_marker"]}
        if block ~ ~ ~ #minecraft:logs align xyz positioned ~.5 ~.5 ~.5 run scoreboard players operation @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam
        if block ~ ~ ~ #tree:oak_flood_fill align xyz positioned ~.5 ~.5 ~.5 run tag @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] add oak_marker
        if block ~ ~ ~ #tree:birch_flood_fill align xyz positioned ~.5 ~.5 ~.5 run tag @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] add birch_marker
        if block ~ ~ ~ #tree:dark_oak_flood_fill align xyz positioned ~.5 ~.5 ~.5 run tag @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] add dark_oak_marker
        if block ~ ~ ~ #tree:acacia_flood_fill align xyz positioned ~.5 ~.5 ~.5 run tag @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] add acacia_marker
        if block ~ ~ ~ #tree:spruce_flood_fill align xyz positioned ~.5 ~.5 ~.5 run tag @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] add spruce_marker
        if block ~ ~ ~ #tree:jungle_flood_fill align xyz positioned ~.5 ~.5 ~.5 run tag @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] add jungle_marker
        if block ~ ~ ~ #minecraft:logs align xyz positioned ~.5 ~.5 ~.5 as @e[type=marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] at @s run function tree:.utils/marker_connectivity/check_neighbors
    scoreboard players set count raycast 0
    execute if block ~ ~ ~ #tree:oak_flood_fill as @e[type=minecraft:marker,tag=oak_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/oak/spread
    execute if block ~ ~ ~ #tree:birch_flood_fill as @e[type=minecraft:marker,tag=birch_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/birch/spread
    execute if block ~ ~ ~ #tree:dark_oak_flood_fill as @e[type=minecraft:marker,tag=dark_oak_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/dark_oak/spread
    execute if block ~ ~ ~ #tree:acacia_flood_fill as @e[type=minecraft:marker,tag=acacia_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/acacia/spread
    execute if block ~ ~ ~ #tree:spruce_flood_fill as @e[type=minecraft:marker,tag=spruce_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/spruce/spread
    execute if block ~ ~ ~ #tree:jungle_flood_fill as @e[type=minecraft:marker,tag=jungle_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/jungle/spread

execute if block ~ ~ ~ minecraft:air run function tree:raycast/log/laser
