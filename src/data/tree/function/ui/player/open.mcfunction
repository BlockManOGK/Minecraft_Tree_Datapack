
#summon the ui minecart stack
execute at @p run summon item_display ~ ~ ~ {view_range:0f,width:0f,height:0f,teleport_duration:0,Tags:["ui","new"],Passengers:[{id:"minecraft:chest_minecart",Invulnerable:1b,Tags:["ui","new"],CustomName:'',CustomDisplayTile:1b,DisplayState:{Name:"minecraft:barrier"},Passengers:[{id:"minecraft:marker",Tags:["ui","new"]}]}]}

#assign a ui.id that is unique to the player and trhe minecart stack
scoreboard players add .global ui.id 1
scoreboard players operation @s ui.id = .global ui.id
scoreboard players operation @e[tag=new] ui.id = .global ui.id

#open initial page
scoreboard players set .type ui 1
execute if items entity @s weapon.* *[custom_data={ui:1b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/tree_select/root/open
execute if items entity @s weapon.* *[custom_data={ui:1b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page

execute if items entity @s weapon.* *[custom_data={ui:2b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/settings/oak/open
execute if items entity @s weapon.* *[custom_data={ui:2b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page

execute if items entity @s weapon.* *[custom_data={ui:3b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/settings/birch/open
execute if items entity @s weapon.* *[custom_data={ui:3b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page

execute if items entity @s weapon.* *[custom_data={ui:4b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/settings/dark_oak/open
execute if items entity @s weapon.* *[custom_data={ui:4b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page

execute if items entity @s weapon.* *[custom_data={ui:5b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/settings/spruce/open
execute if items entity @s weapon.* *[custom_data={ui:5b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page

execute if items entity @s weapon.* *[custom_data={ui:6b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/settings/acacia/open
execute if items entity @s weapon.* *[custom_data={ui:6b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page

execute if items entity @s weapon.* *[custom_data={ui:7b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/menu/settings/jungle/open
execute if items entity @s weapon.* *[custom_data={ui:7b}] run execute as @e[type=chest_minecart,tag=new] run function tree:ui/minecart/load_page



tag @e remove new