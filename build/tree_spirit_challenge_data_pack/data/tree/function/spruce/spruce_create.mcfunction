execute as @s run function tree:ui/player/close
execute unless score spruce deathType >= #1 deathType run scoreboard players add spruce deathType 1
team join spruce @s
scoreboard players enable @s get_team_id
clear @s
item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 5b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute align xyz positioned ~0.5 ~ ~0.5 run tp @s ~ ~1 ~
place feature spruce
fill ~ ~1 ~ ~ ~2 ~ air destroy
spawnpoint @s ~ ~ ~
execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags: ["spruce_heart", "spruce_marker"]}
execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags: ["spruce_marker_Fill", "FloodFill", "XYZ"]}
execute align xyz positioned ~0.5 ~ ~0.5 run summon interaction ~ ~ ~ {width: 1.0001d, height: 1.001d, Tags: ["spruce_heart"]}
execute as @e[type=marker, tag=spruce_heart, limit=1, sort=nearest] run function #bs.id:give_suid
