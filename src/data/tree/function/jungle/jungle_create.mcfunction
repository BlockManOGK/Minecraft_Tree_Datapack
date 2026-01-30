execute as @s run function tree:ui/player/close
execute unless score jungle deathType >= #1 deathType run scoreboard players add jungle deathType 1
team join jungle @s
scoreboard players enable @s get_team_id
clear @s

item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:7b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]


align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
place feature minecraft:mega_jungle_tree
fill ~ ~1 ~ ~ ~2 ~ air destroy

execute at @s positioned ~ ~ ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~1 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}
execute at @s positioned ~ ~2 ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}

spawnpoint @s ~ ~ ~
align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["jungle_heart","jungle_marker"]}
align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["jungle_marker_Fill","FloodFill","XYZ"]}
align xyz positioned ~.5 ~ ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["jungle_heart"]}
execute as @e[type=marker,tag=jungle_heart,limit=1,sort=nearest] run function #bs.id:give_suid