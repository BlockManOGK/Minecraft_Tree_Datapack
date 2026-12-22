advancement revoke @s only tree:enter_overworld
advancement revoke @s only tree:enter_nether

execute if entity @s[team=oak] run function tree:portals/enter_portal {tree:oak_log}
execute if entity @s[team=spruce] run function tree:portals/enter_portal {tree:spruce_log}
execute if entity @s[team=birch] run function tree:portals/enter_portal {tree:birch_log}
execute if entity @s[team=jungle] run function tree:portals/enter_portal {tree:jungle_log}
execute if entity @s[team=acacia] run function tree:portals/enter_portal {tree:acacia_log}
execute if entity @s[team=dark_oak] run function tree:portals/enter_portal {tree:dark_oak_log}


