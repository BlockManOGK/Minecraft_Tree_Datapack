execute as @s run function tree:ui/player/close
execute unless score spruce deathType >= #1 deathType run scoreboard players add spruce deathType 1
team join spruce @s
scoreboard players enable @s get_team_id
clear @s

item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:5b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]


align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
place feature spruce
fill ~ ~1 ~ ~ ~2 ~ air destroy
spawnpoint @s ~ ~ ~
align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["spruce_heart","spruce_marker"]}
align xyz positioned ~.5 ~ ~.5 run summon marker ~ ~ ~ {Tags:["spruce_marker_Fill","FloodFill","XYZ"]}
align xyz positioned ~.5 ~ ~.5 run summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["spruce_heart"]}
execute as @e[type=marker,tag=spruce_heart,limit=1,sort=nearest] run function #bs.id:give_suid