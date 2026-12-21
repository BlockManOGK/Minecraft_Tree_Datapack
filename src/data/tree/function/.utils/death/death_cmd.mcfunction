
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

#death type 1 = damage
$execute if score $(type) deathType matches 1 as @a[team=$(type)] if score @s deathTime matches 0 run function tree:.utils/death/death_do

#death type 2 = instant death
$execute if score $(type) deathType matches 2 as @a[team=$(type)] if score @s deathTime matches 0 run damage @s 999 tree:lack_of_tree
$execute if score $(type) deathType matches 2 as @a[team=$(type)] if score @s deathTime matches 0 run scoreboard players reset @s deathTime

#death type 3 = teleport to heart
$execute if score $(type) deathType matches 3 as @a[team=$(type)] if score @s deathTime matches 0 at @e[type=marker,tag=$(type)_heart] run tp @s ~ ~1 ~
$execute if score $(type) deathType matches 3 as @a[team=$(type)] if score @s deathTime matches 0 run scoreboard players reset @s deathTime

#display action for death timer
$execute as @a[team=$(type)] at @s unless entity @e[type=marker,tag=$(type)_marker,distance=..2.3] if score @s deathTime > green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
$execute as @a[team=$(type)] at @s unless entity @e[type=marker,tag=$(type)_marker,distance=..2.3] if score @s deathTime > red deathTime if score @s deathTime <= green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
$execute as @a[team=$(type)] at @s unless entity @e[type=marker,tag=$(type)_marker,distance=..2.3] if score @s deathTime <= red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

#clear action bar when player is close to log
$execute as @a[team=$(type)] at @s if entity @e[type=marker,tag=$(type)_marker,distance=..2.3] run title @s actionbar ""
