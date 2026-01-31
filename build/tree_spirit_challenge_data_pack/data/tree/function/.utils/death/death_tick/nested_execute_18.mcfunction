execute if score @s deathTime > green deathTime run title @s actionbar [{"score": {"objective": "deathTime", "name": "@s"}, "color": "green"}]
execute if score @s deathTime > red deathTime if score @s deathTime <= green deathTime run title @s actionbar [{"score": {"objective": "deathTime", "name": "@s"}, "color": "yellow"}]
execute if score @s deathTime <= red deathTime run title @s actionbar [{"score": {"objective": "deathTime", "name": "@s"}, "color": "red"}]
