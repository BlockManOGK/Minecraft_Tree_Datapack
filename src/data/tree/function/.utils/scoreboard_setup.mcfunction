
scoreboard objectives add numbers dummy
scoreboard objectives add ui dummy
scoreboard objectives add ui.id dummy
scoreboard objectives add Time dummy
scoreboard objectives add deathType dummy
scoreboard objectives add FloodFill dummy
scoreboard objectives add deathTime dummy
scoreboard objectives add log_break trigger
scoreboard objectives add settings_keep deathCount
scoreboard objectives add health health
scoreboard objectives add isOpped dummy
scoreboard objectives add teams trigger
scoreboard objectives add treeTeam dummy
scoreboard objectives add get_team_id trigger
scoreboard objectives add bs.in dummy
scoreboard objectives add bs.id dummy
scoreboard objectives add bs.cid dummy
scoreboard objectives add raycast dummy




execute unless score Set_tps Time matches 12 run scoreboard players set Set_tps Time 12
execute unless score tps_Time Time matches 0 run scoreboard players set tps_Time Time 0
execute unless score MaxEntities FloodFill matches 3000 run scoreboard players set MaxEntities FloodFill 3000
execute unless score death Time matches 8 run scoreboard players set death Time 8
execute unless score #0 Time matches 0 run scoreboard players set #0 Time 0
execute unless score #1 Time matches 1 run scoreboard players set #1 Time 1
execute unless score red deathTime matches 3 run scoreboard players set red deathTime 3
execute unless score green deathTime matches 5 run scoreboard players set green deathTime 5
execute unless score #1 log_break matches 1 run scoreboard players set #1 log_break 1
execute unless score #1 deathType matches 1 run scoreboard players set #1 deathType 1
execute unless score count teams matches 1 run scoreboard players set count teams 1
execute unless score oak_markers debug matches 0 run scoreboard players set oak_markers debug 0
execute unless score oak_log_break log_break matches 1 run scoreboard players set oak_log_break log_break 1
execute unless score birch_markers debug matches 0 run scoreboard players set birch_markers debug 0
execute unless score birch_log_break log_break matches 1 run scoreboard players set birch_log_break log_break 1
execute unless score dark_oak_markers debug matches 0 run scoreboard players set dark_oak_markers debug 0
execute unless score dark_oak_log_break log_break matches 1 run scoreboard players set dark_oak_log_break log_break 1
execute unless score acacia_markers debug matches 0 run scoreboard players set acacia_markers debug 0
execute unless score acacia_log_break log_break matches 1 run scoreboard players set acacia_log_break log_break 1
execute unless score spruce_markers debug matches 0 run scoreboard players set spruce_markers debug 0
execute unless score spruce_log_break log_break matches 1 run scoreboard players set spruce_log_break log_break 1
execute unless score jungle_markers debug matches 0 run scoreboard players set jungle_markers debug 0
execute unless score jungle_log_break log_break matches 1 run scoreboard players set jungle_log_break log_break 1
execute unless score #1 numbers matches 1 run scoreboard players set #1 numbers 1
execute unless score count raycast matches 0 run scoreboard players set count raycast 0
