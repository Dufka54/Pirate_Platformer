extends CanvasLayer 

func _ready():
	GameManager.pauseMenu = $PauseMenu
	GameManager.winScreen = $WinScreen
	GameManager.scoreLabel = $WinScreen/Label
	GameManager.gainedCoins.connect(updateCoinDisplay)
	
func _process(_delta):
	if Input.is_action_just_pressed('pause'):
		GameManager.pausePlay()
		get_tree().paused = GameManager.paused

func updateCoinDisplay(gainedCoins):
	$CoinDisplay.text = str(GameManager.coins)


func _on_resumebtn_pressed():
	GameManager.resume()

func _on_restartbtn_pressed():
	GameManager.restart()

func _on_mapbtn_pressed():
	GameManager.map()

func _on_quitbtn_pressed():
	GameManager.quit()


func _on_finish_levelbtn_pressed():
	GameManager.map()
