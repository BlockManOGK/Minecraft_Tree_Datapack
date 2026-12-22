#find the team ID that the player chose to join
scoreboard players operation $id.suid bs.in = @s teams

#find the tree type of the team the player chose to join
execute at @e[predicate=bs.id:suid_equal,limit=1]:
    scoreboard players operation @s treeTeam = @s teams

    execute if entity @e[distance=...1,type=marker,tag=acacia_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        function tree:acacia/acacia_join

    execute if entity @e[distance=...1,type=marker,tag=oak_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        function tree:oak/oak_join

    execute if entity @e[distance=...1,type=marker,tag=spruce_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        function tree:spruce/spruce_join

    execute if entity @e[distance=...1,type=marker,tag=dark_oak_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        function tree:dark_oak/dark_oak_join
    
    execute if entity @e[distance=...1,type=marker,tag=birch_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        function tree:birch/birch_join

    execute if entity @e[distance=...1,type=marker,tag=jungle_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        function tree:jungle/jungle_join

#detect if the team ID doesn't exist
execute unless entity @e[predicate=bs.id:suid_equal,limit=1]:
    tellraw @s [{"text":"Error:","color":"dark_red"}," ",{"text":"no team with that ID","color":"white"}]
    scoreboard players reset @s teams
    scoreboard players enable @s teams