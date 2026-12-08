extends CharacterBody2D
class_name Player

@onready var animate: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

@export var speed = 300.0
@export var jump_velocity = -400.0
@export var attacking: bool = false
@export var hit : bool = false

var maxHealth: int = 2
var health: int = 0
var takeDamage: bool = true

func _ready():
	GameManager.damageTaken = 0
	health = maxHealth
	GameManager.player = self

func _physics_process(delta: float):
	if Input.is_action_just_pressed('left'):
		sprite.scale.x = abs(sprite.scale.x) * -1
		$attackArea.scale.x = abs($attackArea.scale.x) * -1
	if Input.is_action_just_pressed('right'):
		sprite.scale.x = abs(sprite.scale.x)
		$attackArea.scale.x = abs($attackArea.scale.x)
	
	if Input.is_action_just_pressed('attack') && !hit:
		attack()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	update_animation()
	move_and_slide()
	
	if position.y >= 800:
		death()

func attack():
	# get_overlapping_areas() detects for anything wihtin the area and put in the list
	var object = $attackArea.get_overlapping_areas()
		
	for area in object:
		if area.get_parent().is_in_group('Enemies'):
			area.get_parent().take_damage(1)
	attacking = true
	animate.play('attack')

func update_animation():
	if !attacking && !hit:
		if velocity.x != 0:
			animate.play('run')
		else:
			animate.play('idle')
			
		if velocity.y < 0:
			animate.play('jump')
		if velocity.y > 0:
			animate.play('fall')

func take_damage(damage_amount: int):
	if takeDamage:
		iframes()
		hit = true
		attacking = false
		animate.play('hit')
		health -= damage_amount
		
		GameManager.damageTaken += 1
		
		if health <= 0:
			death()
	

func iframes():
	takeDamage = false
	await get_tree().create_timer(1).timeout
	takeDamage = true

func death():
	GameManager.respawn_point()
	#GameManager.restart()
	
