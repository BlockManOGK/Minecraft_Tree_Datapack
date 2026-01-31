attribute @s minecraft:knockback_resistance base set 1
damage @s 2 tree:lack_of_tree
execute if score @s health matches 0 run function tree:.utils/death/death_do/nested_execute_0
attribute @s minecraft:knockback_resistance base set 0
