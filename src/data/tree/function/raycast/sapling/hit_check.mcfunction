
execute unless block ~ ~ ~ minecraft:air:
    scoreboard players set count raycast 0
    execute if block ~ ~ ~ minecraft:oak_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["oak_sapling_marker"]}
    execute if block ~ ~ ~ minecraft:birch_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["birch_sapling_marker"]}
    execute if block ~ ~ ~ minecraft:dark_oak_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["dark_oak_sapling_marker"]}
    execute if block ~ ~ ~ minecraft:acacia_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["acacia_sapling_marker"]}
    execute if block ~ ~ ~ minecraft:spruce_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["spruce_sapling_marker"]}
    execute if block ~ ~ ~ minecraft:jungle_sapling align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["jungle_sapling_marker"]}

execute if block ~ ~ ~ minecraft:air run function tree:raycast/sapling/laser
