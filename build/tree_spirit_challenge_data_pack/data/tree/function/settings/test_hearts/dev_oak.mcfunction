team join oak @s
tp @s ~ ~1 ~
execute at @s run setblock ~ ~-1 ~ oak_log
execute at @s align xyz positioned ~0.5 ~-1 ~0.5 run summon marker ~ ~ ~ {Tags: ["oak_heart", "oak_marker"]}
execute at @s align xyz positioned ~0.5 ~-1 ~0.5 run summon marker ~ ~ ~ {Tags: ["oak_marker_Fill", "FloodFill", "XYZ"]}
execute at @s align xyz positioned ~0.5 ~-1 ~0.5 run summon interaction ~ ~ ~ {width: 1.0001d, height: 1.001d, Tags: ["oak_heart"]}
item replace entity @s hotbar.1 with oak_log 32
item replace entity @s hotbar.0 with netherite_axe 1
