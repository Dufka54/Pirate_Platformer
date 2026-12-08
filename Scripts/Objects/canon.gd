extends StaticBody2D
class_name Canon

@export var shooting: bool
@export var score = 100

@onready var animate: AnimationPlayer = $AnimationPlayer
@onready var firept: Marker2D = $Firepoint

var canonBall: PackedScene = load("res://Scenes/Objects/canon_ball.tscn")
var debris: PackedScene = load("res://Scenes/Objects/canon_debris.tscn")
var firerate = 2.5
var maxHealth = 3
var health

func _ready():
	health = maxHealth
	shooting = true
	shoot()
	
	
func shoot():
	while shooting:
		animate.play('fire')
		await get_tree().create_timer(firerate).timeout

func fire():
	var spawnBall = canonBall.instantiate()
	# Changed the scale in the inspector do it faces the right direction
	spawnBall.direction = firept.scale.x
	spawnBall.global_position = firept.position
	# Unlike Unity we have use add_child to make it child node manually
	add_child(spawnBall)
	
	
func take_damage(damage_amount: int):
	health -= damage_amount
	animate.play('hit')
	
	get_node('HealthBar').updateHealthBar(health, maxHealth)
	if health <= 0:
		death()
		
func death():
	GameManager.score += score
	var spawnDebris  = debris.instantiate()
	spawnDebris.global_position = position
	spawnDebris.scale.x = scale.x
	spawnDebris.get_child(1).play('')
	get_tree().get_root().get_child(1).add_child(spawnDebris)
	queue_free()
	
