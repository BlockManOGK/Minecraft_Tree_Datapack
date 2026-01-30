data modify entity @s Items set from storage ui current
data modify storage ui current set from entity @s Items
execute on passengers run data modify entity @s data.previous set from storage ui current
execute at @e[nbt={Items: [{Slot: 0b, id: "minecraft:oak_sapling"}]}, type=chest_minecart, limit=1] at @p as @p run function tree:oak/oak_create
execute at @e[nbt={Items: [{Slot: 0b, id: "miecraft:spruce_sapling"}]}, type=chest_minecart] at @p as @p run function tree:spruce/spruce_create
execute at @e[nbt={Items: [{Slot: 0b, id: "minecraft:jungle_sapling"}]}, type=chest_minecart] at @p as @p run function tree:jungle/jungle_create
execute at @e[nbt={Items: [{Slot: 0b, id: "minecraft:dark_oak_sapling"}]}, type=chest_minecart] at @p as @p run function tree:dark_oak/dark_oak_create
execute at @e[nbt={Items: [{Slot: 0b, id: "minecraft:birch_sapling"}]}, type=chest_minecart] at @p as @p run function tree:birch/birch_create
execute at @e[nbt={Items: [{Slot: 0b, id: "minecraft:acacia_sapling"}]}, type=chest_minecart] at @p as @p run function tree:acacia/acacia_create
