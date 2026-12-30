# balance updates log break functions
# oak log break update
execute if score tps_Time Time matches 1 run function tree:break_block/marker_break {tree:oak}

# birch log break update
execute if score tps_Time Time matches 3 run function tree:break_block/marker_break {tree:birch}

# dark_oak log break update
execute if score tps_Time Time matches 5 run function tree:break_block/marker_break {tree:dark_oak}

# acacia log break update
execute if score tps_Time Time matches 7 run function tree:break_block/marker_break {tree:acacia}

# spruce log break update
execute if score tps_Time Time matches 9 run function tree:break_block/marker_break {tree:spruce}

# jungle log break update
execute if score tps_Time Time matches 11 run function tree:break_block/marker_break {tree:jungle}
