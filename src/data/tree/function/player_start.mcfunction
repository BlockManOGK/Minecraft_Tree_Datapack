# This function is executed when a player joins the game.

#reset players
team join start @s
clear @s

#give player items to choose their team
item replace entity @s hotbar.4 with poisonous_potato[custom_data={ui:1b},minecraft:item_name="MENU",minecraft:rarity=rare,minecraft:custom_model_data={strings:["settings"]}]
