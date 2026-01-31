#east
execute unless entity @s[tag=DoneE,tag=E] positioned ~1 ~ ~ unless entity @e[type=minecraft:marker,tag=FloodFill,distance=...3] if block ~ ~ ~ #flood_fill:acacia_flood_fill run function flood_fill:xyz/acacia/tag_w
#west
execute unless entity @s[tag=DoneW,tag=W] positioned ~-1 ~ ~ unless entity @e[type=minecraft:marker,tag=FloodFill,distance=...3] if block ~ ~ ~ #flood_fill:acacia_flood_fill run function flood_fill:xyz/acacia/tag_e
#up
execute unless entity @s[tag=DoneU,tag=U] positioned ~ ~1 ~ unless entity @e[type=minecraft:marker,tag=FloodFill,distance=...3] if block ~ ~ ~ #flood_fill:acacia_flood_fill run function flood_fill:xyz/acacia/tag_u
#down
execute unless entity @s[tag=DoneD,tag=D] positioned ~ ~-1 ~ unless entity @e[type=minecraft:marker,tag=FloodFill,distance=...3] if block ~ ~ ~ #flood_fill:acacia_flood_fill run function flood_fill:xyz/acacia/tag_d
#north
execute unless entity @s[tag=DoneN,tag=N] positioned ~ ~ ~1 unless entity @e[type=minecraft:marker,tag=FloodFill,distance=...3] if block ~ ~ ~ #flood_fill:acacia_flood_fill run function flood_fill:xyz/acacia/tag_n
#south
execute unless entity @s[tag=DoneS,tag=S] positioned ~ ~ ~-1 unless entity @e[type=minecraft:marker,tag=FloodFill,distance=...3] if block ~ ~ ~ #flood_fill:acacia_flood_fill run function flood_fill:xyz/acacia/tag_s

execute as @e[type=minecraft:marker,tag=acacia_marker_Fill,limit=1024,sort=random] at @s run function flood_fill:xyz/acacia/spread