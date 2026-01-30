execute as @s run function tree:ui/player/close



execute unless score oak deathType >= #1 deathType run scoreboard players add oak deathType 1
team join oak @s
scoreboard players enable @s get_team_id
clear @s

item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:2b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]


execute align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
place feature oak
fill ~ ~1 ~ ~ ~10 ~ air destroy

for i in range(10):
    execute at @s positioned ~ ~i ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}



spawnpoint @s ~ ~ ~
execute align xyz positioned ~.5 ~ ~.5:
    summon marker ~ ~ ~ {Tags:["oak_heart","oak_marker"]}
    summon marker ~ ~ ~ {Tags:["oak_marker_Fill","FloodFill","XYZ"]}
    summon interaction ~ ~ ~ {width:1.0001,height:1.001,Tags:["oak_heart"]}


execute as @e[type=marker,tag=oak_heart,limit=1,sort=nearest] run function #bs.id:give_suid