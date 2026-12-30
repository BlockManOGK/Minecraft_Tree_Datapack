#debug
#---------------------------------------------
kill @e[type=marker]
kill @e[type=interaction]
kill @e[type=chest_minecart,tag=ui]
execute at @e[type=block_display] run setblock ~ ~ ~ air
kill @e[type=block_display]
scoreboard players reset *
function tree:.utils/scoreboard_setup
function tree:.utils/team_setup
team leave @a
advancement revoke @a everything
clear @a minecraft:poisonous_potato[custom_model_data={strings:["settings"]}]
schedule function tree:1s_timer 1s replace
reload
#---------------------------------------------
