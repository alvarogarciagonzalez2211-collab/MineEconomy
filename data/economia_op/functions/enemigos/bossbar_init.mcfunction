# Inicializar bossbar para enemigos
scoreboard objectives add boss_active dummy

bossbar add boss_trial {"text":"Golem de los Cielos","color":"red","bold":true}
bossbar set boss_trial max 200
bossbar set boss_trial value 200
bossbar set boss_trial color red
bossbar set boss_trial style progress