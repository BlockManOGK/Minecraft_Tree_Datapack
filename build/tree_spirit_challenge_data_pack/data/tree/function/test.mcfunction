execute as @s run function tree:ui/player/close
$execute unless score $(tree) deathType >= #1 deathType run scoreboard players add $(tree) deathType 1
$team join $(tree) @s
scoreboard players enable @s get_team_id
clear @s
item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 2b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute align xyz positioned ~0.5 ~ ~0.5 run tp @s ~ ~1 ~
$place feature $(tree)
fill ~ ~1 ~ ~ ~10 ~ air destroy
execute at @s positioned ~ ~ ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~1 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~2 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~3 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~4 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~5 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~6 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~7 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~8 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
execute at @s positioned ~ ~9 ~ run data merge entity @e[type=item, limit=1, distance=..1, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
spawnpoint @s ~ ~ ~
$execute align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["$(tree)_heart","$(tree)_marker"]}
$execute align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["$(tree)_marker_Fill","FloodFill","XYZ"]}
$execute align xyz positioned ~.5 ~ ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["$(tree)_heart"]}
$execute as @e[type=marker,tag=$(tree)_heart,limit=1,sort=nearest] run function #bs.id:give_suid
