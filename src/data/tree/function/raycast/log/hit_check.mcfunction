
execute unless block ~ ~ ~ minecraft:air:
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #minecraft:logs run summon minecraft:marker ~ ~ ~ {Tags:["tree_save_marker"]}
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #minecraft:logs run scoreboard players operation @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] bs.id = @s treeTeam
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #tree:oak_flood_fill run tag @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] add oak_marker
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #tree:birch_flood_fill run tag @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] add birch_marker
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #tree:dark_oak_flood_fill run tag @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] add dark_oak_marker
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #tree:acacia_flood_fill run tag @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] add acacia_marker
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #tree:spruce_flood_fill run tag @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] add spruce_marker
    execute if score @s treeTeam matches 1.. if block ~ ~ ~ #tree:jungle_flood_fill run tag @e[type=marker,tag=tree_save_marker,distance=..0.1,limit=1,sort=nearest] add jungle_marker
    scoreboard players set count raycast 0
    execute if block ~ ~ ~ #tree:oak_flood_fill as @e[type=minecraft:marker,tag=oak_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/oak/spread
    execute if block ~ ~ ~ #tree:birch_flood_fill as @e[type=minecraft:marker,tag=birch_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/birch/spread
    execute if block ~ ~ ~ #tree:dark_oak_flood_fill as @e[type=minecraft:marker,tag=dark_oak_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/dark_oak/spread
    execute if block ~ ~ ~ #tree:acacia_flood_fill as @e[type=minecraft:marker,tag=acacia_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/acacia/spread
    execute if block ~ ~ ~ #tree:spruce_flood_fill as @e[type=minecraft:marker,tag=spruce_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/spruce/spread
    execute if block ~ ~ ~ #tree:jungle_flood_fill as @e[type=minecraft:marker,tag=jungle_marker,limit=1024,sort=random] at @s run function flood_fill:xyz/jungle/spread

execute if block ~ ~ ~ minecraft:air run function tree:raycast/log/laser
