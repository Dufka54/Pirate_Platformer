extends Node
signal gainedCoins(int)
signal levelBeaten()

var curr_checkPoint: checkPoint
var player: Player
var coins: int = 0
var paused: bool = false
var pauseMenu
var winScreen
var scoreLabel
var score: int
var damageTaken = 0

func respawn_point():
	player.health = player.maxHealth
	if curr_checkPoint != null: 
		player.position = curr_checkPoint.global_position

func gainCoins(add_coin: int):
	coins += add_coin
	emit_signal("gainedCoins", add_coin)

func pausePlay():
	paused = !paused
	pauseMenu.visible = paused
	get_tree().paused = true

func resume():
	GameManager.paused = false
	pausePlay()
	
func restart():
	coins = 0
	score = 0
	curr_checkPoint = null            # In case no checkpoint
	get_tree().reload_current_scene()

func win():
	emit_signal("levelBeaten")
	winScreen.visible = true
	scoreLabel.text = "Score:" + str(score)

func map():
	get_tree().change_scene_to_file('res://Scenes/Levels/world_map.tscn')

func quit():
	get_tree().quit()
