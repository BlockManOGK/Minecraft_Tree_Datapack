#get the team ID of the heart the player is standing near and display it in chat

scoreboard players reset @s get_team_id
scoreboard players enable @s get_team_id

execute if entity @e[type=marker,tag=acacia_heart,limit=1,distance=..10] if entity @s[team=acacia] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=acacia_heart,limit=1,distance=..10,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=acacia_heart,limit=1,distance=..10] if entity @s[team=acacia] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]

execute if entity @e[type=marker,tag=birch_heart,limit=1,distance=..10] if entity @s[team=birch] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=birch_heart,limit=1,distance=..10,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=birch_heart,limit=1,distance=..10] if entity @s[team=birch] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]

execute if entity @e[type=marker,tag=dark_oak_heart,distance=..10,limit=1,sort=nearest] if entity @s[team=dark_oak] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=dark_oak_heart,distance=..10,limit=1,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=dark_oak_heart,distance=..10,limit=1,sort=nearest] if entity @s[team=dark_oak] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]

execute if entity @e[type=marker,tag=jungle_heart,limit=1,distance=..10] if entity @s[team=jungle] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=jungle_heart,limit=1,distance=..10,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=jungle_heart,limit=1,distance=..10] if entity @s[team=jungle] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]

execute if entity @e[type=marker,tag=oak_heart,limit=1,distance=..10] if entity @s[team=oak] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=oak_heart,limit=1,distance=..10,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=oak_heart,limit=1,distance=..10] if entity @s[team=oak] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]

execute if entity @e[type=marker,tag=spruce_heart,limit=1,distance=..10] if entity @s[team=spruce] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=spruce_heart,limit=1,distance=..10,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=spruce_heart,limit=1,distance=..10] if entity @s[team=spruce] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]

execute if entity @e[type=marker,tag=jungle_heart,limit=1,distance=..10] if entity @s[team=jungle] run tellraw @s ["team ID is ",{"score":{"name":"@e[type=marker,tag=jungle_heart,limit=1,distance=..10,sort=nearest]","objective":"bs.id"}}]
execute unless entity @e[type=marker,tag=jungle_heart,limit=1,distance=..10] if entity @s[team=jungle] run tellraw @s [{"text":"No tree heart found, you need to be within 10 blocks of a tree heart","color":"#ff0000"}]