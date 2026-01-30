team join spruce @s
tp @s ~ ~1 ~
execute at @s run setblock ~ ~-1 ~ spruce_log
execute at @s align xyz positioned ~0.5 ~-1 ~0.5 run summon marker ~ ~ ~ {Tags: ["spruce_heart", "spruce_marker"]}
execute at @s align xyz positioned ~0.5 ~-1 ~0.5 run summon marker ~ ~ ~ {Tags: ["spruce_marker_Fill", "FloodFill", "XYZ"]}
execute at @s align xyz positioned ~0.5 ~-1 ~0.5 run summon interaction ~ ~ ~ {width: 1.0001d, height: 1.001d, Tags: ["spruce_heart"]}
item replace entity @s hotbar.1 with netherite_axe 1
item replace entity @s hotbar.0 with spruce_log 32
