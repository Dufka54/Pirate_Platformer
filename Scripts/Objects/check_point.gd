extends Node2D
class_name checkPoint

@export var spawnpoint: bool = false
@export var winCondition = false

var activated: bool = false

func _ready():
	if spawnpoint:
		activat()

func activat():
	if winCondition:
		GameManager.win()
	GameManager.curr_checkPoint = self
	activated = true
	$AnimationPlayer.play('activate')


func _on_area_2d_area_entered(area: Area2D):
	if area.get_parent() is Player && !activated:
		activat()
