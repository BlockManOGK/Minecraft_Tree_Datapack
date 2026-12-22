# This function is executed when a player joins the game.

#reset players
team join start @s
scoreboard players reset @s treeTeam
scoreboard players enable @s teams
clear @s

#inventory 1 to 27 and replace with blank barrier
item replace entity @s inventory.0 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.1 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.2 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.3 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.4 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.5 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.6 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.7 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.8 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.9 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.10 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.11 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.12 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.13 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.14 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.15 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.16 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.17 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.18 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.19 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.20 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.21 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.22 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.23 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.24 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.25 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s inventory.26 with minecraft:barrier[minecraft:custom_model_data={strings:["blank"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]

# hotbar slots replace with blank barrier except for slot 4 which is the menu item
item replace entity @s hotbar.0 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.1 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.2 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.3 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.4 with poisonous_potato[custom_data={ui:1b},minecraft:item_name="MENU",minecraft:rarity=rare,minecraft:custom_model_data={strings:["settings"]}]
item replace entity @s hotbar.5 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.6 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.7 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
item replace entity @s hotbar.8 with minecraft:barrier[minecraft:custom_model_data={strings:["empty"]},minecraft:custom_name="",minecraft:tooltip_display={hide_tooltip:1}]
