data modify storage bs:data load.modules[{module: "bs.id", version: "3.2.1"}].enabled set value 1b
execute unless score #bs.id.major_versions load.status matches 2.. if score $bs.id.major load.status matches 3 if score $bs.id.minor load.status matches 2 if score $bs.id.patch load.status matches 1 run return 1
function #bs.load:process/errors/id
return fail
