# marker
summon marker ~ ~ ~ {Tags:["pyro.chinaboeller"]} 
ride @e[type=marker, tag=pyro.chinaboeller, limit=1, sort=nearest] mount @s
# scoreboard
execute on passengers run scoreboard players operation @s pyro.chinaboeller = @p pyro.chinaboeller
scoreboard players reset @p pyro.chinaboeller

# creative
clear @p[gamemode=creative, distance=..2] snowball[custom_data={is_chinaboeller:1b}]