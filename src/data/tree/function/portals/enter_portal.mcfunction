#This function is called when the player enters the overworld
#and places logs by the portal

#Check if the portal is facing north or south
$execute at @s rotated 0 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^-1 ^-1 ^1 #minecraft:logs run setblock ^-1 ^-1 ^1 $(tree)
$execute at @s rotated 0 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^0 ^-1 ^1 #minecraft:logs run setblock ^0 ^-1 ^1 $(tree)
$execute at @s rotated 0 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^-1 ^-1 ^-1 #minecraft:logs run setblock ^-1 ^-1 ^-1 $(tree)
$execute at @s rotated 0 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^0 ^-1 ^-1 #minecraft:logs run setblock ^0 ^-1 ^-1 $(tree)

$execute at @s rotated 0 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^0 ^-1 ^1 #minecraft:logs run setblock ^0 ^-1 ^1 $(tree)
$execute at @s rotated 0 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^1 ^-1 ^1 #minecraft:logs run setblock ^1 ^-1 ^1 $(tree)
$execute at @s rotated 0 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^0 ^-1 ^-1 #minecraft:logs run setblock ^0 ^-1 ^-1 $(tree)
$execute at @s rotated 0 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 0 0 unless block ^1 ^-1 ^-1 #minecraft:logs run setblock ^1 ^-1 ^-1 $(tree)


#Check if the portal is facing east or west
$execute at @s rotated 90 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^-1 ^-1 ^0 #minecraft:logs run setblock ^-1 ^-1 ^0 $(tree)
$execute at @s rotated 90 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^-1 ^-1 ^1 #minecraft:logs run setblock ^-1 ^-1 ^1 $(tree)
$execute at @s rotated 90 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^1 ^-1 ^0 #minecraft:logs run setblock ^1 ^-1 ^0 $(tree)
$execute at @s rotated 90 0 if block ^-1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^1 ^-1 ^1 #minecraft:logs run setblock ^1 ^-1 ^1 $(tree)

$execute at @s rotated 90 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^1 ^-1 ^1 #minecraft:logs run setblock ^1 ^-1 ^1 $(tree)
$execute at @s rotated 90 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^0 ^-1 ^1 #minecraft:logs run setblock ^0 ^-1 ^1 $(tree)
$execute at @s rotated 90 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^1 ^-1 ^-1 #minecraft:logs run setblock ^1 ^-1 ^-1 $(tree)
$execute at @s rotated 90 0 if block ^1 ^0 ^0 minecraft:nether_portal at @s rotated 90 0 unless block ^0 ^-1 ^-1 #minecraft:logs run setblock ^0 ^-1 ^-1 $(tree)
