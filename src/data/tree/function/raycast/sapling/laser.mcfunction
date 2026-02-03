scoreboard players add count raycast 1
execute unless score count raycast matches 40.. positioned ^ ^ ^.2 run function tree:raycast/sapling/hit_check

execute if score count raycast matches 40.. run tellraw @p ["",{"text":"Error:","color":"dark_red"}," Failed to find block. Please replace the block"]
execute if score count raycast matches 40.. run scoreboard players set count raycast 0