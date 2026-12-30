#death handling for each tree team depending on death type selected

execute if score @s treeTeam matches 1.. run scoreboard players operation $id.suid bs.in = @s treeTeam

#death type 1 = damage
$execute if score $(type) deathType matches 1 if score @s deathTime matches 0 run function tree:.utils/death/death_do

#death type 2 = instant death
$execute if score $(type) deathType matches 2 if score @s deathTime matches 0 run damage @s 999 tree:lack_of_tree
$execute if score $(type) deathType matches 2 if score @s deathTime matches 0 run scoreboard players reset @s deathTime

#death type 3 = teleport to heart
$execute if score $(type) deathType matches 3 if score @s deathTime matches 0 at @e[type=marker,tag=tree_save_marker,tag=tree_connected,tag=$(type)_heart,predicate=bs.id:suid_equal,limit=1] run tp @s ~ ~1 ~
$execute if score $(type) deathType matches 3 if score @s deathTime matches 0 run scoreboard players reset @s deathTime

#display action for death timer
execute at @s unless entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..2.3] unless entity @e[type=marker,tag=tree_save_marker,tag=tree_safe,predicate=bs.id:suid_equal,distance=..2.3] if score @s deathTime > green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"green"}]
execute at @s unless entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..2.3] unless entity @e[type=marker,tag=tree_save_marker,tag=tree_safe,predicate=bs.id:suid_equal,distance=..2.3] if score @s deathTime > red deathTime if score @s deathTime <= green deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color": "yellow"}]
execute at @s unless entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..2.3] unless entity @e[type=marker,tag=tree_save_marker,tag=tree_safe,predicate=bs.id:suid_equal,distance=..2.3] if score @s deathTime <= red deathTime run title @s actionbar [{"score":{"objective":"deathTime","name":"@s"},"color":"red"}]

#clear action bar when player is close to log
execute at @s if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..2.3] run title @s actionbar ""
execute at @s if entity @e[type=marker,tag=tree_save_marker,tag=tree_safe,predicate=bs.id:suid_equal,distance=..2.3] run title @s actionbar ""
