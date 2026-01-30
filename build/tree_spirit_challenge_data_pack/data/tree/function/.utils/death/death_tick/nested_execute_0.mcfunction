scoreboard players reset @s settings_keep
execute at @s run kill @e[type=item, nbt={Item: {components: {"minecraft:custom_model_data": {strings: ["settings"]}}}}]
clear @s minecraft:poisonous_potato[minecraft:custom_model_data={strings: ["settings"]}]
execute as @s[team=acacia] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 6b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute as @s[team=birch] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 3b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute as @s[team=dark_oak] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 4b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute as @s[team=oak] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 2b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute as @s[team=spruce] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 5b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
execute as @s[team=jungle] run item replace entity @s hotbar.8 with poisonous_potato[minecraft:item_name="settings", custom_data={ui: 7b}, minecraft:custom_model_data={strings: ["settings"]}, food={nutrition: 0, saturation: 0, eat_seconds: 111111111}]
