# death function to handle player damage

# set knockback resistance to prevent knockback
attribute @s minecraft:knockback_resistance base set 1
 
damage @s 2 tree:lack_of_tree

# set settings_keep so player settings item is not dropped
execute if score @s health matches 0:
    scoreboard players reset @s deathTime
    scoreboard players set @s settings_keep 1

# reset knockback resistance
attribute @s minecraft:knockback_resistance base set 0