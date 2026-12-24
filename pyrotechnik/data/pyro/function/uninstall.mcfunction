tellraw @s [{"color":"green","text":"Everything form the Data Pack is removed\n"},{"bold":true,"color":"gold","text":"You can now remove the Data Pack from the \"datapacks\" folder in your wolrd folder"}]

## remove scoreboards
scoreboard objectives remove pyro.chinaboeller
scoreboard objectives remove pyro.chinaboeller.delay
scoreboard objectives remove pyro.fire
scoreboard objectives remove pyro.spruefontaene.lifetime
scoreboard objectives remove pyro.spruefontaene.sound

## remove storage
data remove storage pyro:config {}

## clear items
#  knallerbse
clear @a snowball[custom_data={is_knallerbse:true}]
#  chinaböller
clear @a snowball[custom_data={is_chinaboeller:true}]
clear @a paper[custom_data={is_chinaboeller:true}]

## kill entitys
#  knallerbse
kill @e[type=minecraft:snowball, nbt={Item:{components:{"minecraft:custom_data":{is_knallerbse: 1b}}}}]
kill @e[tag=pyro.knallerbse]
#  chinaböller
kill @e[type=minecraft:snowball, nbt={Item:{components:{"minecraft:custom_data":{is_chinaboeller: 1b}}}}]
kill @e[tag=pyro.chinaboeller]