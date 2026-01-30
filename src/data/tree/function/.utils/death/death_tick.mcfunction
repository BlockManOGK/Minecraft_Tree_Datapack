
#settings_keep is set when player dies
execute as @a if score @s settings_keep matches 1 if score @s health matches 20:
    # reset settings keep score
    scoreboard players reset @s settings_keep

    # remove old settings item that drops
    execute at @s run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_model_data":{strings:["settings"]}}}}]
    clear @s minecraft:poisonous_potato[minecraft:custom_model_data={strings:["settings"]}]

    # give settings item based on tree team
    execute as @s[team=acacia] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:6b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]
    execute as @s[team=birch] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:3b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]
    execute as @s[team=dark_oak] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:4b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]
    execute as @s[team=oak] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:2b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]
    execute as @s[team=spruce] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:5b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]
    execute as @s[team=jungle] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings",custom_data={ui:7b},minecraft:custom_model_data={strings:["settings"]},food={nutrition:0,saturation:0,eat_seconds:111111111}]


#death handling for each tree team depending on death type selected

#oak death
execute if score oak deathType matches 1 as @a[team=oak] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score oak deathType matches 2 as @a[team=oak] if score @s deathTime matches 0:
    damage @s 999 tree:lack_of_tree
    scoreboard players reset @s deathTime
execute if score oak deathType matches 3 as @a[team=oak] if score @s deathTime matches 0:
    at @e[type=marker,tag=oak_heart] run tp @s ~ ~1 ~
    scoreboard players reset @s deathTime
    
#set action bar and bar color for oak death timer
execute as @a[team=oak] at @s unless entity @e[type=marker,tag=oak_marker,distance=..2.3]:
    if score @s deathTime >  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
    if score @s deathTime >  red deathTime if score @s deathTime <=  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
    if score @s deathTime <=  red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

execute as @a[team=oak] at @s if entity @e[type=marker,tag=oak_marker,distance=..2.3] unless entity @e[type=marker,tag=oak_heart,distance=..3] run title @s actionbar ""


#birch death
execute if score birch deathType matches 1 as @a[team=birch] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score birch deathType matches 2 as @a[team=birch] if score @s deathTime matches 0:
    damage @s 999 tree:lack_of_tree
    scoreboard players reset @s deathTime
execute if score birch deathType matches 3 as @a[team=birch] if score @s deathTime matches 0:
    at @e[type=marker,tag=birch_heart] run tp @s ~ ~1 ~
    scoreboard players reset @s deathTime

#set action bar and bar color for birch death timer
execute as @a[team=birch] at @s unless entity @e[type=marker,tag=birch_marker,distance=..2.3]:
    if score @s deathTime >  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
    if score @s deathTime >  red deathTime if score @s deathTime <=  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
    if score @s deathTime <=  red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

execute as @a[team=birch] at @s if entity @e[type=marker,tag=birch_marker,distance=..2.3] unless entity @e[type=marker,tag=birch_heart,distance=..3] run title @s actionbar ""


#dark_oak death
execute if score dark_oak deathType matches 1 as @a[team=dark_oak] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score dark_oak deathType matches 2 as @a[team=dark_oak] if score @s deathTime matches 0:
    damage @s 999 tree:lack_of_tree
    scoreboard players reset @s deathTime
execute if score dark_oak deathType matches 3 as @a[team=dark_oak] if score @s deathTime matches 0:
    at @e[type=marker,tag=dark_oak_heart] run tp @s ~ ~1 ~
    scoreboard players reset @s deathTime

#set action bar and bar color for dark_oak death timer
execute as @a[team=dark_oak] at @s unless entity @e[type=marker,tag=dark_oak_marker,distance=..2.3]:
    if score @s deathTime >  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
    if score @s deathTime >  red deathTime if score @s deathTime <=  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
    if score @s deathTime <=  red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

execute as @a[team=dark_oak] at @s if entity @e[type=marker,tag=dark_oak_marker,distance=..2.3] unless entity @e[type=marker,tag=dark_oak_heart,distance=..3] run title @s actionbar ""


#acacia death
execute if score acacia deathType matches 1 as @a[team=acacia] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score acacia deathType matches 2 as @a[team=acacia] if score @s deathTime matches 0:
    damage @s 999 tree:lack_of_tree
    scoreboard players reset @s deathTime
execute if score acacia deathType matches 3 as @a[team=acacia] if score @s deathTime matches 0:
    at @e[type=marker,tag=acacia_heart] run tp @s ~ ~1 ~
    scoreboard players reset @s deathTime

#set action bar and bar color for acacia death timer
execute as @a[team=acacia] at @s unless entity @e[type=marker,tag=acacia_marker,distance=..2.3]:
    if score @s deathTime >  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
    if score @s deathTime >  red deathTime if score @s deathTime <=  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
    if score @s deathTime <=  red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

execute as @a[team=acacia] at @s if entity @e[type=marker,tag=acacia_marker,distance=..2.3] unless entity @e[type=marker,tag=acacia_heart,distance=..3] run title @s actionbar ""


#spruce death
execute if score spruce deathType matches 1 as @a[team=spruce] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score spruce deathType matches 2 as @a[team=spruce] if score @s deathTime matches 0:
    damage @s 999 tree:lack_of_tree
    scoreboard players reset @s deathTime
execute if score spruce deathType matches 3 as @a[team=spruce] if score @s deathTime matches 0:
    at @e[type=marker,tag=spruce_heart] run tp @s ~ ~1 ~
    scoreboard players reset @s deathTime

#set action bar and bar color for spruce death timer
execute as @a[team=spruce] at @s unless entity @e[type=marker,tag=spruce_marker,distance=..2.3]:
    if score @s deathTime >  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
    if score @s deathTime >  red deathTime if score @s deathTime <=  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
    if score @s deathTime <=  red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

execute as @a[team=spruce] at @s if entity @e[type=marker,tag=spruce_marker,distance=..2.3] unless entity @e[type=marker,tag=spruce_heart,distance=..3] run title @s actionbar ""

#jungle death
execute if score jungle deathType matches 1 as @a[team=jungle] if score @s deathTime matches 0 run function tree:.utils/death/death_do
execute if score jungle deathType matches 2 as @a[team=jungle] if score @s deathTime matches 0:
    damage @s 999 tree:lack_of_tree
    scoreboard players reset @s deathTime
execute if score jungle deathType matches 3 as @a[team=jungle] if score @s deathTime matches 0:
    at @e[type=marker,tag=jungle_heart] run tp @s ~ ~1 ~
    scoreboard players reset @s deathTime

#set action bar and bar color for jungle death timer
execute as @a[team=jungle] at @s unless entity @e[type=marker,tag=jungle_marker,distance=..2.3]:
    if score @s deathTime >  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
    if score @s deathTime >  red deathTime if score @s deathTime <=  green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
    if score @s deathTime <=  red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

execute as @a[team=jungle] at @s if entity @e[type=marker,tag=jungle_marker,distance=..2.3] unless entity @e[type=marker,tag=jungle_heart,distance=..3] run title @s actionbar ""
