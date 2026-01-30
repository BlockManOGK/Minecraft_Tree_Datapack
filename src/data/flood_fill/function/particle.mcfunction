

execute at @s[tag=Oak_heart] run particle minecraft:crit ~0 ~1.1 ~0 0 0 0 0 1 force
execute at @s[tag=birch_heart] run particle minecraft:crit ~0 ~1.1 ~0 0 0 0 0 1 force
execute at @s[tag=Dark_Oak_heart] run particle minecraft:crit ~0 ~1.1 ~0 0 0 0 0 1 force
execute at @s[tag=acacia_heart] run particle minecraft:crit ~0 ~1.1 ~0 0 0 0 0 1 force
execute at @s[tag=spruce_heart] run particle minecraft:crit ~0 ~1.1 ~0 0 0 0 0 1 force
execute at @s[tag=jungle_heart] run particle minecraft:crit ~0 ~1.1 ~0 0 0 0 0 1 force

execute if score oak_markers debug matches 1 run execute at @s[tag=XYZ] unless entity @e[type=marker,tag=Oak_heart,distance=...4] run particle minecraft:happy_villager ~0 ~1 ~0 0 0 0 0 1 force
execute if score birch_markers debug matches 1 run execute at @s[tag=XYZ] unless entity @e[type=marker,tag=birch_heart,distance=...4] run particle minecraft:happy_villager ~0 ~1 ~0 0 0 0 0 1 force
execute if score dark_oak_markers debug matches 1 run execute at @s[tag=XYZ] unless entity @e[type=marker,tag=Dark_Oak_heart,distance=...4] run particle minecraft:happy_villager ~0 ~1 ~0 0 0 0 0 1 force
execute if score acacia_markers debug matches 1 run execute at @s[tag=XYZ] unless entity @e[type=marker,tag=acacia_heart,distance=...4] run particle minecraft:happy_villager ~0 ~1 ~0 0 0 0 0 1 force
execute if score spruce_markers debug matches 1 run execute at @s[tag=XYZ] unless entity @e[type=marker,tag=spruce_heart,distance=...4] run particle minecraft:happy_villager ~0 ~1 ~0 0 0 0 0 1 force
execute if score jungle_markers debug matches 1 run execute at @s[tag=XYZ] unless entity @e[type=marker,tag=jungle_heart,distance=...4] run particle minecraft:happy_villager ~0 ~1 ~0 0 0 0 0 1 force