#Create a new birch heart without a tree
team join birch @s

tp @s ~ ~1 ~
execute at @s run setblock ~ ~-1 ~ birch_log
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["birch_heart","birch_marker"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["birch_marker","FloodFill","XYZ"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["birch_heart"]}


item replace entity @s hotbar.1 with birch_log 32
item replace entity @s hotbar.0 with netherite_axe 1