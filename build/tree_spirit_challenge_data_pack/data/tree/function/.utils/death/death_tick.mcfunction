execute as @a if score @s settings_keep matches 1 if score @s health matches 20 run function tree:.utils/death/death_tick/nested_execute_0
execute if score oak deathType matches 1 as @a[team=oak] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score oak deathType matches 2 as @a[team=oak] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_1
execute if score oak deathType matches 3 as @a[team=oak] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_2
execute as @a[team=oak] at @s unless entity @e[type=marker, tag=oak_marker, distance=..2.3] run function tree:.utils/death/death_tick/nested_execute_3
execute as @a[team=oak] at @s if entity @e[type=marker, tag=oak_marker, distance=..2.3] unless entity @e[type=marker, tag=oak_heart, distance=..3] run title @s actionbar ""
execute if score birch deathType matches 1 as @a[team=birch] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score birch deathType matches 2 as @a[team=birch] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_4
execute if score birch deathType matches 3 as @a[team=birch] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_5
execute as @a[team=birch] at @s unless entity @e[type=marker, tag=birch_marker, distance=..2.3] run function tree:.utils/death/death_tick/nested_execute_6
execute as @a[team=birch] at @s if entity @e[type=marker, tag=birch_marker, distance=..2.3] unless entity @e[type=marker, tag=birch_heart, distance=..3] run title @s actionbar ""
execute if score dark_oak deathType matches 1 as @a[team=dark_oak] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score dark_oak deathType matches 2 as @a[team=dark_oak] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_7
execute if score dark_oak deathType matches 3 as @a[team=dark_oak] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_8
execute as @a[team=dark_oak] at @s unless entity @e[type=marker, tag=dark_oak_marker, distance=..2.3] run function tree:.utils/death/death_tick/nested_execute_9
execute as @a[team=dark_oak] at @s if entity @e[type=marker, tag=dark_oak_marker, distance=..2.3] unless entity @e[type=marker, tag=dark_oak_heart, distance=..3] run title @s actionbar ""
execute if score acacia deathType matches 1 as @a[team=acacia] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score acacia deathType matches 2 as @a[team=acacia] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_10
execute if score acacia deathType matches 3 as @a[team=acacia] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_11
execute as @a[team=acacia] at @s unless entity @e[type=marker, tag=acacia_marker, distance=..2.3] run function tree:.utils/death/death_tick/nested_execute_12
execute as @a[team=acacia] at @s if entity @e[type=marker, tag=acacia_marker, distance=..2.3] unless entity @e[type=marker, tag=acacia_heart, distance=..3] run title @s actionbar ""
execute if score spruce deathType matches 1 as @a[team=spruce] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score spruce deathType matches 2 as @a[team=spruce] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_13
execute if score spruce deathType matches 3 as @a[team=spruce] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_14
execute as @a[team=spruce] at @s unless entity @e[type=marker, tag=spruce_marker, distance=..2.3] run function tree:.utils/death/death_tick/nested_execute_15
execute as @a[team=spruce] at @s if entity @e[type=marker, tag=spruce_marker, distance=..2.3] unless entity @e[type=marker, tag=spruce_heart, distance=..3] run title @s actionbar ""
execute if score jungle deathType matches 1 as @a[team=jungle] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score jungle deathType matches 2 as @a[team=jungle] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_16
execute if score jungle deathType matches 3 as @a[team=jungle] if score @s deathTime matches 0 run function tree:.utils/death/death_tick/nested_execute_17
execute as @a[team=jungle] at @s unless entity @e[type=marker, tag=jungle_marker, distance=..2.3] run function tree:.utils/death/death_tick/nested_execute_18
execute as @a[team=jungle] at @s if entity @e[type=marker, tag=jungle_marker, distance=..2.3] unless entity @e[type=marker, tag=jungle_heart, distance=..3] run title @s actionbar ""
