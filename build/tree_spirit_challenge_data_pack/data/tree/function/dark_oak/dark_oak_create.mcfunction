execute as @s run function tree:ui/player/close
execute unless score dark_oak deathType >= #1 deathType run scoreboard players add dark_oak deathType 1
team join dark_oak @s
scoreboard players enable @s get_team_id
clear @s
item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 4b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute align xyz positioned ~0.5 ~ ~0.5 run tp @s ~ ~1 ~
place feature dark_oak
fill ~ ~1 ~ ~ ~2 ~ air destroy
execute at @s positioned ~ ~ ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~1 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~2 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
spawnpoint @s ~ ~ ~
execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags: ["dark_oak_heart", "dark_oak_marker"]}
execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags: ["dark_oak_marker_Fill", "FloodFill", "XYZ"]}
execute align xyz positioned ~0.5 ~ ~0.5 run summon interaction ~ ~ ~ {width: 1.0001d, height: 1.001d, Tags: ["dark_oak_heart"]}
execute as @e[type=marker, tag=dark_oak_heart, limit=1, sort=nearest] run function #bs.id:give_suid
