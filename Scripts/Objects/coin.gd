extends Node2D
class_name Coin

@export var score = 10
@export var coins = 1

func _ready():
	$AnimationPlayer.play('idle')

func _on_area_2d_area_entered(area: Area2D):
	if area.get_parent() is Player:
		GameManager.gainCoins(coins)
		GameManager.score += score
		$AnimationPlayer.play('vanish')
		await  $AnimationPlayer.animation_finished
		queue_free()
