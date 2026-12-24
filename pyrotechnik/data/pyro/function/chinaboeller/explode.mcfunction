kill @e[type=block_display, sort=nearest, limit=1]
kill @e[type=snowball, nbt={Item:{components:{"minecraft:custom_data":{is_chinaboeller: 1b}}}}, sort=nearest, limit=1]
kill @s[type=marker]

scoreboard players reset @s pyro.chinaboeller

clear @s[type=player] snowball[custom_data={is_chinaboeller:1b}]
particle explosion ~ ~ ~
particle campfire_signal_smoke ~ ~ ~ 0 0 0 0.03 100
playsound entity.generic.explode ambient @a ~ ~ ~ 4

# damage
execute if data storage pyro:config {damage:true} as @a[distance=..1] run damage @s 2 explosion at ~ ~ ~