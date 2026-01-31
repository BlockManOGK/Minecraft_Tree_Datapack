data modify storage bs:data load.modules append value {module: "bs.id", version: "3.2.1", enabled: 0b}
scoreboard players add $bs.id.major load.status 0
scoreboard players add $bs.id.minor load.status 0
scoreboard players add $bs.id.patch load.status 0
execute unless score $bs.id.major load.status matches 3 run scoreboard players add #bs.id.major_versions load.status 1
execute unless score $bs.id.major load.status matches ..3 run return 0
execute if score $bs.id.major load.status matches 3 unless score $bs.id.minor load.status matches ..2 run return 0
execute if score $bs.id.major load.status matches 3 if score $bs.id.minor load.status matches 2 unless score $bs.id.patch load.status matches ..1 run return 0
scoreboard players set $bs.id.major load.status 3
scoreboard players set $bs.id.minor load.status 2
scoreboard players set $bs.id.patch load.status 1
