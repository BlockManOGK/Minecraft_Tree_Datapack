#Create a new spruce heart without a tree
team join spruce @s

tp @s ~ ~1 ~
execute at @s run setblock ~ ~-1 ~ spruce_log
execute at @s align xyz positioned ~.5 ~-.5 ~.5 run summon marker ~ ~ ~ {Tags:["spruce_heart","tree_heart","spruce_marker","tree_save_marker","tree_connected"]}
execute as @e[type=marker,tag=spruce_heart,limit=1,sort=nearest] run function #bs.id:give_suid
scoreboard players operation @s treeTeam = @e[type=marker,tag=spruce_heart,limit=1,sort=nearest] bs.id
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["spruce_marker","FloodFill","XYZ"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["spruce_heart"]}



item replace entity @s hotbar.1 with netherite_axe 1
item replace entity @s hotbar.0 with spruce_log 32