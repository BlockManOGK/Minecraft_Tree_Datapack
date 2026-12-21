#Create a new acacia heart without a tree
team join acacia @s

tp @s ~ ~1 ~
execute at @s setblock ~ ~-1 ~ acacia_log
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["acacia_heart","acacia_marker"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon marker ~ ~ ~ {Tags:["acacia_marker","FloodFill","XYZ"]}
execute at @s align xyz positioned ~.5 ~-1 ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["acacia_heart"]}


item replace entity @s hotbar.1 with acacia_log 32
item replace entity @s hotbar.0 with netherite_axe 1