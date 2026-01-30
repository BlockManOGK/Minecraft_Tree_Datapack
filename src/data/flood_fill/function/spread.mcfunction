##XZ Plane
execute as @s[tag=XZ] run function flood_fill:xz/spread

##XY Plane
execute as @s[tag=XY] run function flood_fill:xy/spread

##YZ Plane
execute as @s[tag=YZ] run function flood_fill:yz/spread

##XYZ Planes
execute as @s[tag=XYZ,tag=oak_marker_Fill] run function flood_fill:xyz/oak/spread
execute as @s[tag=XYZ,tag=birch_marker_Fill] run function flood_fill:xyz/birch/spread
execute as @s[tag=XYZ,tag=Dark_oak_marker_Fill] run function flood_fill:xyz/dark_oak/spread
execute as @s[tag=XYZ,tag=acacia_marker_Fill] run function flood_fill:xyz/acacia/spread
execute as @s[tag=XYZ,tag=spruce_marker_Fill] run function flood_fill:xyz/spruce/spread
execute as @s[tag=XYZ,tag=jungle_marker_Fill] run function flood_fill:xyz/jungle/spread

##XYZC Planes
execute as @s[tag=XYZC] run function flood_fill:xyzc/spread