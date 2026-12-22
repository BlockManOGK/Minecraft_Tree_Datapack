scoreboard players operation $id.suid bs.in = @s bs.id

execute unless entity @s[tag=tree_connected] positioned ~1 ~ ~ if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..0.01] run function tree:.utils/marker_connectivity/connect
execute unless entity @s[tag=tree_connected] positioned ~-1 ~ ~ if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..0.01] run function tree:.utils/marker_connectivity/connect
execute unless entity @s[tag=tree_connected] positioned ~ ~1 ~ if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..0.01] run function tree:.utils/marker_connectivity/connect
execute unless entity @s[tag=tree_connected] positioned ~ ~-1 ~ if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..0.01] run function tree:.utils/marker_connectivity/connect
execute unless entity @s[tag=tree_connected] positioned ~ ~ ~1 if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..0.01] run function tree:.utils/marker_connectivity/connect
execute unless entity @s[tag=tree_connected] positioned ~ ~ ~-1 if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..0.01] run function tree:.utils/marker_connectivity/connect
