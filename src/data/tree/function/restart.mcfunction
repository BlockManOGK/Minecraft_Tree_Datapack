#debug
#---------------------------------------------
kill @e[type=marker]
kill @e[type=interaction]
kill @e[type=chest_minecart,tag=ui]
scoreboard players reset *
function tree:.utils/scoreboard_setup
team leave @a
advancement revoke @a everything
clear @a minecraft:poisonous_potato[custom_model_data={strings:["settings"]}]
schedule function tree:1s_timer 1s replace
reload
#---------------------------------------------
