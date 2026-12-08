extends Node2D

var direction
var speed: float = 200.0
var lifetime: float = 1.8
var hit: bool = false

func ready():
	await get_tree().create_timer(lifetime).timeout
	die() 
	
func _physics_process(delta):
	position.x += abs(speed * delta) * direction
	
func die():
	hit = true
	speed = 0.0
	$AnimationPlayer.play('hit')


func _on_area_2d_area_entered(area: Area2D):
	if area.get_parent() is Player && !hit:
		area.get_parent().take_damage(1)
		die()
