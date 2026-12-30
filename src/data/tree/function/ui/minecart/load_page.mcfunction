#update page & history
data modify entity @s Items set from storage ui current
data modify storage ui current set from entity @s Items
execute on passengers run data modify entity @s data.previous set from storage ui current


execute at @e[nbt={Items:[{Slot:0b,id:"minecraft:oak_sapling"}]},type=chest_minecart,limit=1] at @p as @p run function tree:.utils/teams/tree_create {tree:oak,ui:2b}
execute at @e[nbt={Items:[{Slot:0b,id:"minecraft:birch_sapling"}]},type=chest_minecart] at @p as @p run function tree:.utils/teams/tree_create {tree:birch,ui:3b}
execute at @e[nbt={Items:[{Slot:0b,id:"minecraft:dark_oak_sapling"}]},type=chest_minecart] at @p as @p run function tree:.utils/teams/tree_create {tree:dark_oak,ui:4b}
execute at @e[nbt={Items:[{Slot:0b,id:"minecraft:spruce_sapling"}]},type=chest_minecart] at @p as @p run function tree:.utils/teams/tree_create {tree:spruce,ui:5b}
execute at @e[nbt={Items:[{Slot:0b,id:"minecraft:acacia_sapling"}]},type=chest_minecart] at @p as @p run function tree:.utils/teams/tree_create {tree:acacia,ui:6b}
execute at @e[nbt={Items:[{Slot:0b,id:"minecraft:jungle_sapling"}]},type=chest_minecart] at @p as @p run function tree:.utils/teams/tree_create {tree:jungle,ui:7b}