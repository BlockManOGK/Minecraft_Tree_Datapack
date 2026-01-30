# balance updates log break functions
# oak log break update
execute if score tps_Time Time matches 1:
    if score CountOak FloodFill < MaxEntities FloodFill if score oak_log_break log_break matches 0 run function tree:oak/break/log_break
    if score CountOak FloodFill < MaxEntities FloodFill if score oak_log_break log_break matches 1 run function tree:oak/break/marker_break

# birch log break update
execute if score tps_Time Time matches 3:
    if score CountBirch FloodFill < MaxEntities FloodFill if score birch_log_break log_break matches 0 run function tree:birch/break/log_break
    if score CountBirch FloodFill < MaxEntities FloodFill if score birch_log_break log_break matches 1 run function tree:birch/break/marker_break

# dark_oak log break update
execute if score tps_Time Time matches 5:
    if score CountDark_Oak FloodFill < MaxEntities FloodFill if score dark_oak_log_break log_break matches 0 run function tree:dark_oak/break/log_break
    if score CountDark_Oak FloodFill < MaxEntities FloodFill if score dark_oak_log_break log_break matches 1 run function tree:dark_oak/break/marker_break

# acacia log break update
execute if score tps_Time Time matches 7:
    if score CountAcacia FloodFill < MaxEntities FloodFill if score acacia_log_break log_break matches 0 run function tree:acacia/break/log_break
    if score CountAcacia FloodFill < MaxEntities FloodFill if score acacia_log_break log_break matches 1 run function tree:acacia/break/marker_break

# spruce log break update
execute if score tps_Time Time matches 9:
    if score CountSpruce FloodFill < MaxEntities FloodFill if score spruce_log_break log_break matches 0 run function tree:spruce/break/log_break
    if score CountSpruce FloodFill < MaxEntities FloodFill if score spruce_log_break log_break matches 1 run function tree:spruce/break/marker_break

# jungle log break update
execute if score tps_Time Time matches 11:
    if score CountJungle FloodFill < MaxEntities FloodFill if score jungle_log_break log_break matches 0 run function tree:jungle/break/log_break
    if score CountJungle FloodFill < MaxEntities FloodFill if score jungle_log_break log_break matches 1 run function tree:jungle/break/marker_break

function tree:.utils/death/death_do_tick