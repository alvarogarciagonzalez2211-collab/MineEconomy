# Spawn boss (Golem de hierro/Oso polar/Devastador)
# Usa: /function economia_op:enemigos/spawn_boss

summon iron_golem ~ ~ ~ {CustomName:'{"text":"Golem de los Cielos","color":"gold","bold":true}',DeathLootTable:"economia_op:entities/golem_boss",Health:200.0f,Attributes:[{Name:"generic.maxHealth",Base:200.0d},{Name:"generic.attackDamage",Base:20.0d},{Name:"generic.movementSpeed",Base:0.3d}],ActiveEffects:[{Id:14b,Amplifier:0b,Duration:999999,ShowParticles:0b}]}