execute if score @s treeTeam matches 1.. run scoreboard players operation $id.suid bs.in = @s treeTeam
execute if score @s treeTeam matches 1.. if entity @e[type=marker,tag=tree_save_marker,predicate=bs.id:suid_equal,distance=..2.3] run scoreboard players operation @s deathTime = death Time
execute if score @s treeTeam matches 1.. unless entity @e[type=marker,tag=tree_save_marker,predicate=bs.id:suid_equal,distance=..2.3] run scoreboard players remove @s deathTime 1
