#If holding ui item, teleport it
execute if items entity @s weapon.* *[custom_data={ui:1b}] run function tree:ui/player/teleport
execute if items entity @s weapon.* *[custom_data={ui:2b}] run function tree:ui/player/teleport
execute if items entity @s weapon.* *[custom_data={ui:3b}] run function tree:ui/player/teleport
execute if items entity @s weapon.* *[custom_data={ui:4b}] run function tree:ui/player/teleport
execute if items entity @s weapon.* *[custom_data={ui:5b}] run function tree:ui/player/teleport
execute if items entity @s weapon.* *[custom_data={ui:6b}] run function tree:ui/player/teleport
execute if items entity @s weapon.* *[custom_data={ui:7b}] run function tree:ui/player/teleport

#If not holding ui item and has one, close it
execute unless items entity @s weapon.* *[custom_data={ui:1b}] \
unless items entity @s weapon.* *[custom_data={ui:2b}] \
unless items entity @s weapon.* *[custom_data={ui:3b}] \
unless items entity @s weapon.* *[custom_data={ui:4b}] \
unless items entity @s weapon.* *[custom_data={ui:5b}] \
unless items entity @s weapon.* *[custom_data={ui:6b}] \
unless items entity @s weapon.* *[custom_data={ui:7b}] \
if score @s ui.id matches 0.. run function tree:ui/player/close
