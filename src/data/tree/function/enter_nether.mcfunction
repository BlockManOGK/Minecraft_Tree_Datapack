
advancement revoke @s only tree:enter_nether

execute at @s rotated 0 0:
    if block ^ ^ ^1 minecraft:nether_portal:
        execute at @s rotated 0 0:
            fill ^1 ^-1 ^1 ^0 ^-1 ^1 minecraft:oak_log
            fill ^1 ^-1 ^-1 ^0 ^-1 ^-1 minecraft:oak_log 
    if block ^ ^ ^-1 minecraft:nether_portal:
        execute at @s rotated 0 0:
            fill ^0 ^-1 ^1 ^-1 ^-1 ^1 minecraft:oak_log
            fill ^0 ^-1 ^-1 ^-1 ^-1 ^-1 minecraft:oak_log 

execute at @s rotated 90 0:
    if block ^ ^ ^1 minecraft:nether_portal:
        execute at @s rotated 0 0:
            fill ^1 ^-1 ^1 ^0 ^-1 ^1 minecraft:oak_log
            fill ^1 ^-1 ^-1 ^0 ^-1 ^-1 minecraft:oak_log 
    if block ^ ^ ^-1 minecraft:nether_portal:
        execute at @s rotated 0 0:
            fill ^0 ^-1 ^1 ^-1 ^-1 ^1 minecraft:oak_log
            fill ^0 ^-1 ^-1 ^-1 ^-1 ^-1 minecraft:oak_log 


