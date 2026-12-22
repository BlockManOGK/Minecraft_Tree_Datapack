#Create a new dark_oak heart without a tree
team join dark_oak @s

tp @s ~ ~1 ~
execute at @s run setblock ~ ~-1 ~ dark_oak_log
execute at @s align xyz positioned ~.5 ~-.5 ~.5 run summon marker ~ ~ ~ {Tags:["dark_oak_heart","tree_heart","dark_oak_marker","tree_save_marker","tree_connected"]}
execute as @e[type=marker,tag=dark_oak_heart,limit=1,sort=nearest] run function #bs.id:give_suid
scoreboard players operation @s treeTeam = @e[type=marker,tag=dark_oak_heart,limit=1,sort=nearest] bs.id
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["dark_oak_marker","FloodFill","XYZ"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["dark_oak_heart"]}


item replace entity @s hotbar.1 with dark_oak_log 32
item replace entity @s hotbar.0 with netherite_axe 1