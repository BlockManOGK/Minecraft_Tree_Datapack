scoreboard players operation $id.suid bs.in = @s bs.id
tag @e[type=marker,tag=tree_save_marker,tag=!tree_heart,predicate=bs.id:suid_equal] remove tree_connected
function tree:.utils/marker_connectivity/propagate
