execute as @s run function tree:ui/player/close
execute unless score acacia deathType >= #1 deathType run scoreboard players add acacia deathType 1
team join acacia @s
scoreboard players enable @s get_team_id
clear @s

item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:6b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]


align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
place feature acacia
fill ~ ~1 ~ ~ ~10 ~ air destroy

execute at @s positioned ~ ~ ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~1 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~2 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~3 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~4 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~5 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~6 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~7 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~8 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~9 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~10 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}

spawnpoint @s ~ ~ ~
align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["acacia_heart","acacia_marker"]}
align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["acacia_marker_Fill","FloodFill","XYZ"]}
align xyz positioned ~.5 ~ ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["acacia_heart"]}
execute as @e[type=marker,tag=acacia_heart,limit=1,sort=nearest] run function #bs.id:give_suid
