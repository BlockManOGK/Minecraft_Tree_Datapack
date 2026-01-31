execute store result score #size bs.cid if entity @e[scores={bs.cid=1..}]
execute if score #size bs.cid < #counter bs.cid run scoreboard players set $id.cuid.check bs.in 0
execute if score #size bs.cid < #counter bs.cid run function bs.id:update_cuids/loop
