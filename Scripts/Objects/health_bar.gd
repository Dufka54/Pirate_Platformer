extends Control

@onready var fillMax = $ColorRect.size.x

var fullAmount : float

func updateHealthBar(health, maxHealth):
	fullAmount = (float(health) / maxHealth) * fillMax
	# 2/3 = 0.66 * 24px = 18px left
	$ColorRect.size.x = fullAmount
	
