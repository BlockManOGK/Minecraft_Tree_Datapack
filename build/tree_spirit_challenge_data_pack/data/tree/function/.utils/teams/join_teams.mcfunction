scoreboard players operation $id.suid bs.in = @s teams
execute at @e[predicate=bs.id:suid_equal, limit=1] run function tree:.utils/teams/join_teams/nested_execute_6
execute unless entity @e[predicate=bs.id:suid_equal, limit=1] run function tree:.utils/teams/join_teams/nested_execute_7
