$execute if block ~ ~ ~ #tree:$(type)_flood_fill run summon minecraft:marker ~ ~ ~ {Tags:["$(type)_marker","tree_save_marker","tree_safe"]}
$execute if block ~ ~ ~ #tree:$(type)_flood_fill if score @s bs.id matches 1.. run scoreboard players operation @e[type=marker,tag=$(type)_marker,tag=tree_save_marker,distance=..0.01,limit=1,sort=nearest] bs.id = @s bs.id
