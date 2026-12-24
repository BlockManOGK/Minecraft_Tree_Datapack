# when a sapling grows, this function is called find all logs in the tree and place markers

$execute at @s run function tree:.utils/sapling/scan_column {type:$(type)}

function tree:.utils/marker_connectivity/propagate

kill @s