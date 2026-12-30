
#find the team ID that the player chose to join
scoreboard players operation $id.suid bs.in = @s teams

#find the tree type of the team the player chose to join
execute at @e[predicate=bs.id:suid_equal,limit=1]:
    scoreboard players operation @s treeTeam = @s teams

    execute if entity @e[distance=..1,type=marker,tag=acacia_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        team join acacia @s
        scoreboard players enable @s get_team_id
        clear @s
        spawnpoint @s ~ ~ ~

    execute if entity @e[distance=..1,type=marker,tag=oak_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        team join oak @s
        scoreboard players enable @s get_team_id
        clear @s
        spawnpoint @s ~ ~ ~

    execute if entity @e[distance=..1,type=marker,tag=spruce_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        team join spruce @s
        scoreboard players enable @s get_team_id
        clear @s
        spawnpoint @s ~ ~ ~

    execute if entity @e[distance=..1,type=marker,tag=dark_oak_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        team join dark_oak @s
        scoreboard players enable @s get_team_id
        clear @s
        spawnpoint @s ~ ~ ~

    execute if entity @e[distance=..1,type=marker,tag=birch_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        team join birch @s
        scoreboard players enable @s get_team_id
        clear @s
        spawnpoint @s ~ ~ ~

    execute if entity @e[distance=..1,type=marker,tag=jungle_heart]:
        align xyz positioned ~.5 ~ ~.5 run tp @s ~ ~1 ~
        team join jungle @s
        scoreboard players enable @s get_team_id
        clear @s
        spawnpoint @s ~ ~ ~

#detect if the team ID doesn't exist
execute unless entity @e[predicate=bs.id:suid_equal,limit=1]:
    tellraw @s [{"text":"Error:","color":"dark_red"}," ",{"text":"no team with that ID","color":"white"}]

#alow the player to join a team
scoreboard players reset @s teams
scoreboard players enable @s teams