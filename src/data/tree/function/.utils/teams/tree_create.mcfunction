# This runs when a player creates a tree. It sets up the tree and gives the player the settings item.
execute as @s run function tree:ui/player/close

# set death type for tree team if not already set
$execute unless score $(tree) deathType >= #1 deathType run scoreboard players add $(tree) deathType 1

# join the tree team and enable get_team_id score for player
$team join $(tree) @s
scoreboard players enable @s get_team_id

clear @s

# give player settings item based on tree team
$item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:$(ui)b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]

# create tree at player location
execute align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
$place feature $(tree)
fill ~ ~1 ~ ~ ~10 ~ air destroy
# set log to custom tree logs
for i in range(10):
    execute at @s positioned ~ ~i ~ run data merge entity @e[type=item,limit=1,distance=..1,sort=nearest] {Item:{components:{"minecraft:custom_name":"Tree log"}}}

spawnpoint @s ~ ~ ~

# create heart marker and give it a unique ID
setblock ~ ~ ~ minecraft:barrier
$execute align xyz positioned ~.5 ~.5 ~.5 run summon marker ~ ~ ~ {Tags:["$(tree)_heart","tree_heart","$(tree)_marker","tree_save_marker","tree_connected","FloodFill","XYZ"]}
$execute align xyz positioned ~ ~ ~ run summon block_display ~ ~ ~ {block_state:{id:$(tree)_log},width:1,height:1,Tags:["$(tree)_heart"]}
execute as @s run function #bs.id:give_suid
$execute as @e[type=marker,tag=$(tree)_marker,limit=1,sort=nearest] run function #bs.id:give_suid
$scoreboard players operation @s treeTeam = @e[type=marker,tag=$(tree)_heart,limit=1,sort=nearest] bs.id




