execute at @s run data merge entity @e[type=item, limit=1, distance=..2, sort=nearest] {Item: {components: {"minecraft:custom_name": "Tree log"}}}
kill @s
