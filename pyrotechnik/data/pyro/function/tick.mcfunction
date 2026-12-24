## Knallerbse
#  throw
execute as @e[type=minecraft:snowball, nbt={Item:{components:{"minecraft:custom_data":{is_knallerbse: 1b}}}}] at @s unless data entity @s {Passengers:[{id:"minecraft:marker"}]} run summon marker ~ ~ ~ {Tags:["pyro.knallerbse"]}
execute as @e[type=minecraft:snowball, nbt={Item:{components:{"minecraft:custom_data":{is_knallerbse: 1b}}}}] unless data entity @s {Passengers:[{id:"minecraft:marker"}]} run ride @e[type=marker,tag=pyro.knallerbse,limit=1,sort=nearest] mount @s
#  explode
execute as @e[type=minecraft:marker, tag=pyro.knallerbse] at @s unless predicate pyro:snowball_vehicle run function pyro:knallerbse/explode

## Chinaböller
#  light
execute as @a store result storage pyro:data offhand_damage float 1 run data get entity @s equipment.offhand.components.minecraft:damage
execute as @a[nbt={equipment:{offhand:{id:"minecraft:flint_and_steel"}},SelectedItem:{id:"minecraft:paper",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}}] unless data entity @s {Inventory:[{id:"minecraft:snowball",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}]} run item modify entity @s weapon.mainhand pyro:chinaboeller/prepare
execute as @a[nbt={SelectedItem:{id:"minecraft:paper",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}}] unless data entity @s {equipment:{offhand:{id:"minecraft:flint_and_steel"}}} run item modify entity @s weapon.mainhand pyro:chinaboeller/reset
execute as @a[nbt={equipment:{offhand:{id:"minecraft:paper",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}}}] run item modify entity @s weapon.mainhand pyro:chinaboeller/reset
execute as @a[nbt={SelectedItem:{id:"minecraft:paper",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}}] if data entity @s {Inventory:[{id:"minecraft:snowball",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}]} run item modify entity @s weapon.mainhand pyro:chinaboeller/reset
#  light>delay
execute as @a[scores={pyro.chinaboeller.delay=0..}] run scoreboard players remove @s pyro.chinaboeller.delay 1
execute as @a[scores={pyro.chinaboeller.delay=0}] run function pyro:chinaboeller/give_lit
#  explode
execute as @a[scores={pyro.chinaboeller=100}] run title @s actionbar [{"color":"red","text":"████"},{"color":"black","text":"-----"}]
execute as @a[scores={pyro.chinaboeller=80}] run title @s actionbar [{"color":"red","text":"████"},{"color":"black","text":"----"},{"color":"gold","text":"-"}]
execute as @a[scores={pyro.chinaboeller=60}] run title @s actionbar [{"color":"red","text":"████"},{"color":"black","text":"---"},{"color":"gold","text":"--"}]
execute as @a[scores={pyro.chinaboeller=40}] run title @s actionbar [{"color":"red","text":"████"},{"color":"black","text":"--"},{"color":"gold","text":"---"}]
execute as @a[scores={pyro.chinaboeller=20}] run title @s actionbar [{"color":"red","text":"████"},{"color":"black","text":"-"},{"color":"gold","text":"----"}]
execute as @a[scores={pyro.chinaboeller=0}] run title @s actionbar [{"color":"red","text":"████"},{"color":"gold","text":"-----"}]
execute as @e[type=marker, scores={pyro.chinaboeller=80}] at @s as @e[type=block_display, tag=pyro.chinaboeller, sort=nearest, limit=1] run data merge entity @s {CustomName: [{"color":"red","text":"████"},{"color":"black","text":"----"},{"color":"gold","text":"-"}]}
execute as @e[type=marker, scores={pyro.chinaboeller=60}] at @s as @e[type=block_display, tag=pyro.chinaboeller, sort=nearest, limit=1] run data merge entity @s {CustomName: [{"color":"red","text":"████"},{"color":"black","text":"---"},{"color":"gold","text":"--"}]}
execute as @e[type=marker, scores={pyro.chinaboeller=40}] at @s as @e[type=block_display, tag=pyro.chinaboeller, sort=nearest, limit=1] run data merge entity @s {CustomName: [{"color":"red","text":"████"},{"color":"black","text":"--"},{"color":"gold","text":"---"}]}
execute as @e[type=marker, scores={pyro.chinaboeller=20}] at @s as @e[type=block_display, tag=pyro.chinaboeller, sort=nearest, limit=1] run data merge entity @s {CustomName: [{"color":"red","text":"████"},{"color":"black","text":"-"},{"color":"gold","text":"----"}]}
execute as @e[scores={pyro.chinaboeller=0}] at @s run function pyro:chinaboeller/explode
execute as @e[scores={pyro.chinaboeller=0..}] run scoreboard players remove @s pyro.chinaboeller 1
#  plant
execute as @e[type=minecraft:marker, tag=pyro.chinaboeller, tag=!pyro.planted] at @s unless predicate pyro:snowball_vehicle run function pyro:chinaboeller/plant
#  throw
execute as @e[type=snowball, nbt={Item:{components:{"minecraft:custom_data":{is_chinaboeller: 1b}}}}] at @s unless data entity @s {Passengers:[{id:"minecraft:marker"}]} run function pyro:chinaboeller/throw

## Sprühfontäne
#  plant
execute as @e[type=interaction, tag=pyro.spruefontaene, tag=!pyro.planted] at @s if entity @e[type=interaction, tag=pyro.spruefontaene, tag=pyro.planted, distance=..0.1] run summon item ~ ~ ~ {PickupDelay:10,Motion:[0.01,0.2,0.01],Item:{id:"minecraft:bat_spawn_egg",count:1,components:{"minecraft:entity_data":{id:"minecraft:interaction",width:0.25f,height:0.5f,Tags:["pyro.spruefontaene"]},"minecraft:item_model":"minecraft:red_candle","minecraft:item_name":{"bold":true,"color":"light_purple","text":"Sprühfontäne"}}}}
execute as @e[type=interaction, tag=pyro.spruefontaene, tag=!pyro.planted] at @s if entity @e[type=interaction, tag=pyro.spruefontaene, tag=pyro.planted, distance=..0.1] run kill @s
execute as @e[type=interaction, tag=pyro.spruefontaene] at @s if block ~ ~-1 ~ air run summon item ~ ~ ~ {PickupDelay:10,Motion:[0.01,0.2,0.01],Item:{id:"minecraft:bat_spawn_egg",count:1,components:{"minecraft:entity_data":{id:"minecraft:interaction",width:0.25f,height:0.5f,Tags:["pyro.spruefontaene"]},"minecraft:item_model":"minecraft:red_candle","minecraft:item_name":{"bold":true,"color":"light_purple","text":"Sprühfontäne"}}}}
execute as @e[type=interaction, tag=pyro.spruefontaene] at @s if block ~ ~-1 ~ air run kill @e[type=block_display, tag=pyro.spruefontaene, sort=nearest, limit=1, distance=..0.1]
execute as @e[type=interaction, tag=pyro.spruefontaene] at @s if block ~ ~-1 ~ air run kill @s
execute as @e[type=interaction, tag=pyro.spruefontaene] unless entity @s[tag=pyro.planted] at @s run function pyro:spruefontaene/plant
#  light
execute as @e[type=interaction, tag=pyro.spruefontaene] on target if data entity @s {SelectedItem:{id:"minecraft:flint_and_steel"}} run function pyro:spruefontaene/light with entity @s
execute as @e[type=interaction, tag=pyro.spruefontaene, nbt={interaction:{}}] run data remove entity @s interaction
#  lifetime
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit] run scoreboard players remove @s pyro.spruefontaene.lifetime 1
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit, scores={pyro.spruefontaene.lifetime=..-60}] at @s run kill @e[type=interaction, tag=pyro.spruefontaene, sort=nearest, limit=1]
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit, scores={pyro.spruefontaene.lifetime=..-60}] run kill @s
#  sound
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit] run scoreboard players add @s pyro.spruefontaene.sound 1
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit, scores={pyro.spruefontaene.sound=10.., pyro.spruefontaene.lifetime=1..}] at @s run playsound minecraft:weather.rain ambient @a ~ ~ ~ 1 2
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit, scores={pyro.spruefontaene.sound=10..}] run scoreboard players reset @s pyro.spruefontaene.sound
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit, scores={pyro.spruefontaene.lifetime=-5}] at @s run playsound block.fire.extinguish ambient @a ~ ~ ~
#  spray
execute as @e[type=block_display, tag=pyro.spruefontaene, tag=pyro.lit, scores={pyro.spruefontaene.lifetime=1..}] at @s run particle flame ~ ~0.8 ~ 0 0.3 0 0.025 5

## Burning
execute as @a store result score @s pyro.fire run data get entity @s Fire
execute if data storage pyro:config {explode_when_burning:false} run return fail
#  Knallerbse
execute as @a at @s if score @s pyro.fire matches 0.. if data entity @s {Inventory:[{id:"minecraft:snowball",components:{"minecraft:custom_data":{is_knallerbse:1b}}}]} run function pyro:knallerbse/explode
execute as @a at @s if score @s pyro.fire matches 0.. if data entity @s {Inventory:[{id:"minecraft:snowball",components:{"minecraft:custom_data":{is_knallerbse:1b}}}]} run clear @s snowball[custom_data={is_knallerbse:1b}] 1
#  Chinaböller
execute as @a at @s if score @s pyro.fire matches 0.. if data entity @s {Inventory:[{id:"minecraft:snowball",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}]} run function pyro:chinaboeller/explode
execute as @a at @s if score @s pyro.fire matches 0.. if data entity @s {Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}]} run function pyro:chinaboeller/explode
execute as @a at @s if score @s pyro.fire matches 0.. if data entity @s {Inventory:[{id:"minecraft:snowball",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}]} run clear @s snowball[custom_data={is_chinaboeller:1b}] 1
execute as @a at @s if score @s pyro.fire matches 0.. if data entity @s {Inventory:[{id:"minecraft:paper",components:{"minecraft:custom_data":{is_chinaboeller:1b}}}]} run clear @s paper[custom_data={is_chinaboeller:1b}] 1