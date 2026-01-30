execute unless score $bs.load.major load.status matches 3 run return 0
execute unless score $bs.load.minor load.status matches 2 run return 0
execute unless score $bs.load.patch load.status matches 1 run return 0
execute unless function #bs.load:process/validate run return fail
data modify storage bs:ctx _ set value []
data modify storage bs:ctx _ append from storage bs:data load.modules[{enabled: 1b}]
data modify storage bs:data load.status set value []
function bs.load:v3.2.1/status/module
tellraw @a "\n\u2714 BOOKSHELF\n \u2022 Modules Loaded Successfully\n"
tellraw @a "\u25c7 Loaded Modules: \n \u2022 nbt bs:data load.status[]"
return 1
