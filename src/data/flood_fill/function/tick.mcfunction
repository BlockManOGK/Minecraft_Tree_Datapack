##COUNT FLOOD FILL ENTITIES
execute store result score CountOak FloodFill if entity @e[type=minecraft:marker,tag=oak_marker_Fill]
execute store result score CountBirch FloodFill if entity @e[type=minecraft:marker,tag=birch_marker_Fill]
execute store result score CountDark_Oak FloodFill if entity @e[type=minecraft:marker,tag=dark_oak_marker_Fill]
execute store result score CountAcacia FloodFill if entity @e[type=minecraft:marker,tag=acacia_marker_Fill]
execute store result score CountSpruce FloodFill if entity @e[type=minecraft:marker,tag=spruce_marker_Fill]
execute store result score CountJungle FloodFill if entity @e[type=minecraft:marker,tag=jungle_marker_Fill]

##SHOW FLOOD FILL ENTITIY POSITIONS
execute as @e[type=minecraft:marker,tag=FloodFill] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker,tag=Oak_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker,tag=birch_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker,tag=dark_oak_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker,tag=acacia_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker,tag=spruce_heart] at @s run function flood_fill:particle
execute as @e[type=minecraft:marker,tag=jungle_heart] at @s run function flood_fill:particle

#SPREAD
#execute as @e[type=minecraft:marker,tag=Oak_heart] at @s run function flood_fill:xyz/oak/spread
#execute as @e[type=minecraft:marker,tag=birch_heart] at @s run function flood_fill:xyz/birch/spread
#execute as @e[type=minecraft:marker,tag=dark_oak_heart] at @s run function flood_fill:xyz/dark_oak/spread
#execute as @e[type=minecraft:marker,tag=acacia_heart] at @s run function flood_fill:xyz/acacia/spread
#execute as @e[type=minecraft:marker,tag=spruce_heart] at @s run function flood_fill:xyz/spruce/spread
#execute as @e[type=minecraft:marker,tag=jungle_heart] at @s run function flood_fill:xyz/jungle/spread

##KILL ALL
execute if entity @e[type=minecraft:marker,tag=FloodFill,tag=KillAll] as @e[tag=FloodFill] at @s run function flood_fill:kill_all