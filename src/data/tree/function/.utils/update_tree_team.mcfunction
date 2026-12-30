execute if score @s treeTeam matches 1..:
    scoreboard players operation $id.suid bs.in = @s treeTeam
    if entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..2.3] run scoreboard players operation @s deathTime = death Time
    if entity @e[type=marker,tag=tree_save_marker,tag=tree_safe,predicate=bs.id:suid_equal,distance=..2.3] run scoreboard players operation @s deathTime = death Time
    unless score @s deathTime matches 0 unless entity @e[type=marker,tag=tree_save_marker,tag=tree_connected,predicate=bs.id:suid_equal,distance=..2.3] unless entity @e[type=marker,tag=tree_save_marker,tag=tree_safe,predicate=bs.id:suid_equal,distance=..2.3] run scoreboard players remove @s deathTime 1
