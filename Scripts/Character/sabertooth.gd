extends CharacterBody2D
class_name Sabertooth

@export var score = 50

var speed = -60.0
var faceRight: bool = false
var dead: bool = false
var hit : bool = false
var canAttack = true
var maxHealth = 3
var health

func _ready():
	health = maxHealth
	$AnimationPlayer.play('run')
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if !$RayCast2D.is_colliding() && is_on_floor():
		flip()
	velocity.x = speed

	move_and_slide()
	
func flip():
	faceRight = !faceRight
	scale.x = abs(scale.x) * -1
	
	if faceRight:
		speed = abs(speed)
	else:
		speed = abs(speed) * -1

func take_damage(damage_amount: int):
	if !dead:
		$AnimationPlayer.play('hit')
		
		health -= damage_amount
		get_node('HealthBar').updateHealthBar(health, maxHealth)
	
		if health < 0:
			death()

func _on_hit_box_area_entered(area: Area2D):
	if area.get_parent() is Player && !dead && !canAttack:
		area.get_parent().take_damage(1)

func getHit():
	hit = !hit
	
	if hit:
		speed = 0
		canAttack = false
	else:
		canAttack = true
		$AnimationPlayer.play('run')

func death():
	GameManager.score += score
	dead = true
	speed = 0
	$AnimationPlayer.play("die")
