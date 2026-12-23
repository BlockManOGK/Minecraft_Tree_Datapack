#Create a new jungle heart without a tree

tp @s ~ ~1 ~
execute at @s run setblock ~ ~-1 ~ jungle_log
execute at @s align xyz positioned ~.5 ~-.5 ~.5 run summon marker ~ ~ ~ {Tags:["jungle_heart","tree_heart","jungle_marker","tree_save_marker","tree_connected"]}
execute as @e[type=marker,tag=jungle_heart,limit=1,sort=nearest] run function #bs.id:give_suid
scoreboard players operation @s treeTeam = @e[type=marker,tag=jungle_heart,limit=1,sort=nearest] bs.id
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["jungle_marker","FloodFill","XYZ"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["jungle_heart"]}

