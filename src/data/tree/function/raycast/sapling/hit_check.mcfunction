
execute unless block ~ ~ ~ minecraft:air if score @s treeTeam matches 1..:
    scoreboard players set count raycast 0
    if block ~ ~ ~ minecraft:oak_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["oak_sapling_marker"]}
    if block ~ ~ ~ minecraft:oak_sapling align xyz positioned ~.5 ~ ~.5 run scoreboard players operation @e[type=marker,tag=oak_sapling_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam
    
    if block ~ ~ ~ minecraft:birch_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["birch_sapling_marker"]}
    if block ~ ~ ~ minecraft:birch_sapling align xyz positioned ~.5 ~ ~.5 run scoreboard players operation @e[type=marker,tag=birch_sapling_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam
    
    if block ~ ~ ~ minecraft:dark_oak_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["dark_oak_sapling_marker"]}
    if block ~ ~ ~ minecraft:dark_oak_sapling align xyz positioned ~.5 ~ ~.5 run scoreboard players operation @e[type=marker,tag=dark_oak_sapling_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam
    
    if block ~ ~ ~ minecraft:acacia_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["acacia_sapling_marker"]}
    if block ~ ~ ~ minecraft:acacia_sapling align xyz positioned ~.5 ~ ~.5 run scoreboard players operation @e[type=marker,tag=acacia_sapling_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam
    
    if block ~ ~ ~ minecraft:spruce_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["spruce_sapling_marker"]}
    if block ~ ~ ~ minecraft:spruce_sapling align xyz positioned ~.5 ~ ~.5 run scoreboard players operation @e[type=marker,tag=spruce_sapling_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam
    
    if block ~ ~ ~ minecraft:jungle_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["jungle_sapling_marker"]}
    if block ~ ~ ~ minecraft:jungle_sapling align xyz positioned ~.5 ~ ~.5 run scoreboard players operation @e[type=marker,tag=jungle_sapling_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s treeTeam

execute if block ~ ~ ~ minecraft:air run function tree:raycast/sapling/laser
