kill @e[type=marker]
kill @e[type=interaction]
kill @e[type=chest_minecart, tag=ui]
scoreboard players reset *
team leave @a
clear @a minecraft:poisonous_potato[custom_model_data={strings: ["settings"]}]
function tree:.utils/scoreboard_setup
function tree:.utils/team_setup
schedule function tree:1s_timer 1s replace
forceload add 0 0 0 0
setblock 0 -64 0 yellow_shulker_box
advancement revoke @a only tree:throw_item
advancement revoke @a only tree:placed_block
