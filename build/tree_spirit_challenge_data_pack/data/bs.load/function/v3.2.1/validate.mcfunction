execute unless score $bs.load.major load.status matches 3 run return 0
execute unless score $bs.load.minor load.status matches 2 run return 0
execute unless score $bs.load.patch load.status matches 1 run return 0
execute unless data storage bs:data load.errors run return 1
forceload add -30000000 1600
setblock -30000000 1 1600 minecraft:air
setblock -30000000 0 1600 minecraft:test_block[mode=log]{mode: "log", message: "\u274c [Bookshelf] Failed to load some modules due to version conflicts. Run /reload in-game for details."}
setblock -30000000 1 1600 minecraft:redstone_block
tellraw @a "BOOKSHELF\n \u2022 Version Conflict Detected\n"
execute if data storage bs:data load.errors[{major: 1b}] run tellraw @a "\u25c7 Major Conflict: "
execute if data storage bs:data load.errors[{major: 0b}] run tellraw @a "\u25c7 Minor/Patch Conflict: "
execute unless data storage bs:data load.errors[{major: 1b}] run tellraw @a "\n\u2139 Download and place this \n at the end of your datapack list.\n"
execute if data storage bs:data load.errors[{major: 1b}] run tellraw @a "\n\u274c Cannot be resolved. Please use the same major version across all datapacks or use them at your own risk.\n"
return fail
