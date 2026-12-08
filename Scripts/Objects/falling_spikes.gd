extends Node2D

@export var speed = 160.0
var curr_speed = 0.0

@onready var spawn_pos = global_position

func _physics_process(delta):
	position.y += curr_speed * delta

func _on_hit_box_area_entered(area: Area2D):
	if area.get_parent() is Player:
		area.get_parent().take_damage(1)
		queue_free()


func _on_player_detection_area_entered(area: Area2D):
	if area.get_parent() is Player:
		$AnimationPlayer.play("shake")
		
func fall():
	curr_speed = speed
	await get_tree().create_timer(5).timeout
	# To spawn the spike to its back position
	position = spawn_pos
	curr_speed = 0
