# when a sapling grows, this function is called find all logs in the tree and place markers
for i in range(0, 32):
    $execute at @s positioned ~ ~i ~ if block ~ ~ ~ #tree:$(type)_flood_fill run summon minecraft:marker ~ ~ ~ {Tags:["$(type)_marker"]}
