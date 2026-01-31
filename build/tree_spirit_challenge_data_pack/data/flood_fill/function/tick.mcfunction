execute store result score CountOak FloodFill if entity @e[type=minecraft:marker, tag=oak_marker_Fill]
execute store result score CountBirch FloodFill if entity @e[type=minecraft:marker, tag=birch_marker_Fill]
execute store result score CountDark_Oak FloodFill if entity @e[type=minecraft:marker, tag=dark_oak_marker_Fill]
execute store result score CountAcacia FloodFill if entity @e[type=minecraft:marker, tag=acacia_marker_Fill]
execute store result score CountSpruce FloodFill if entity @e[type=minecraft:marker, tag=spruce_marker_Fill]
execute store result score CountJungle FloodFill if entity @e[type=minecraft:marker, tag=jungle_marker_Fill]
execute as @e[type=minecraft:marker, tag=FloodFill] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker, tag=oak_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker, tag=birch_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker, tag=dark_oak_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker, tag=acacia_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker, tag=spruce_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker, tag=jungle_heart] at @s run function flood_fill:particle
execute if entity @e[type=minecraft:marker, tag=FloodFill, tag=KillAll] as @e[tag=FloodFill] at @s run function flood_fill:kill_all
