execute at @p run summon item_display ~ ~ ~ {view_range: 0.0f, width: 0.0f, height: 0.0f, teleport_duration: 0, Tags: ["ui", "new"], Passengers: [{id: "minecraft:chest_minecart", Invulnerable: 1b, Tags: ["ui", "new"], CustomName: "", CustomDisplayTile: 1b, DisplayState: {Name: "minecraft:barrier"}, Passengers: [{id: "minecraft:marker", Tags: ["ui", "new"]}]}]}
scoreboard players add .global ui.id 1
scoreboard players operation @s ui.id = .global ui.id
scoreboard players operation @e[tag=new] ui.id = .global ui.id
scoreboard players set .type ui 1
execute if items entity @s weapon.* *[custom_data={ui: 1b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/tree_select/root/open
execute if items entity @s weapon.* *[custom_data={ui: 1b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
execute if items entity @s weapon.* *[custom_data={ui: 2b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/settings/oak/open
execute if items entity @s weapon.* *[custom_data={ui: 2b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
execute if items entity @s weapon.* *[custom_data={ui: 3b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/settings/birch/open
execute if items entity @s weapon.* *[custom_data={ui: 3b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
execute if items entity @s weapon.* *[custom_data={ui: 4b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/settings/dark_oak/open
execute if items entity @s weapon.* *[custom_data={ui: 4b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
execute if items entity @s weapon.* *[custom_data={ui: 5b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/settings/spruce/open
execute if items entity @s weapon.* *[custom_data={ui: 5b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
execute if items entity @s weapon.* *[custom_data={ui: 6b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/settings/acacia/open
execute if items entity @s weapon.* *[custom_data={ui: 6b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
execute if items entity @s weapon.* *[custom_data={ui: 7b}] as @e[type=chest_minecart, tag=new] run function tree:ui/menu/settings/jungle/open
execute if items entity @s weapon.* *[custom_data={ui: 7b}] as @e[type=chest_minecart, tag=new] run function tree:ui/minecart/load_page
tag @e remove new
