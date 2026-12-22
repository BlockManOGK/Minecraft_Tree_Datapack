# This function is a timer that runs every second to check if players are near their 
# respective tree markers and updates their deathTime score accordingly.
# It also handles the sapling spread for each tree type.

schedule function tree:1s_timer 1s replace

execute as @a[team=oak] at @s run function tree:.utils/update_tree_team
execute as @a[team=birch] at @s run function tree:.utils/update_tree_team
execute as @a[team=dark_oak] at @s run function tree:.utils/update_tree_team
execute as @a[team=spruce] at @s run function tree:.utils/update_tree_team
execute as @a[team=acacia] at @s run function tree:.utils/update_tree_team
execute as @a[team=jungle] at @s run function tree:.utils/update_tree_team


execute as @a[team=oak] run function tree:.utils/death/death_cmd {type:oak}
execute as @a[team=birch] run function tree:.utils/death/death_cmd {type:birch}
execute as @a[team=dark_oak] run function tree:.utils/death/death_cmd {type:dark_oak}
execute as @a[team=acacia] run function tree:.utils/death/death_cmd {type:acacia}
execute as @a[team=spruce] run function tree:.utils/death/death_cmd {type:spruce}
execute as @a[team=jungle] run function tree:.utils/death/death_cmd {type:jungle}

#sapling spread
execute as @e[type=minecraft:marker,tag=oak_sapling_marker,limit=1024,sort=random] at @s if block ~ ~ ~ #tree:oak_flood_fill run function tree:sapling {type:oak}
execute as @e[type=minecraft:marker,tag=birch_sapling_marker,limit=1024,sort=random] at @s if block ~ ~ ~ #tree:birch_flood_fill run function tree:sapling {type:birch}
execute as @e[type=minecraft:marker,tag=dark_oak_sapling_marker,limit=1024,sort=random] at @s if block ~ ~ ~ #tree:dark_oak_flood_fill run function tree:sapling {type:dark_oak}
execute as @e[type=minecraft:marker,tag=acacia_sapling_marker,limit=1024,sort=random] at @s if block ~ ~ ~ #tree:acacia_flood_fill run function tree:sapling {type:acacia}
execute as @e[type=minecraft:marker,tag=spruce_sapling_marker,limit=1024,sort=random] at @s if block ~ ~ ~ #tree:spruce_flood_fill run function tree:sapling {type:spruce}
execute as @e[type=minecraft:marker,tag=jungle_sapling_marker,limit=1024,sort=random] at @s if block ~ ~ ~ #tree:jungle_flood_fill run function tree:sapling {type:jungle}