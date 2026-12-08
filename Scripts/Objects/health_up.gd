extends Node2D

func _ready():
	$AnimationPlayer.play('idle')
	

func _on_area_2d_area_entered(area):
	if area.get_parent() is Player:
		area.get_parent().maxHealth += 1
		area.get_parent().health += 1
		queue_free()
