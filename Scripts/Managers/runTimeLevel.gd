extends Node
class_name RunTimeLevel

@onready var levelName = name 

var maxScore = 0
var maxCoins = 0


'''
func _ready():
	GameManager.levelBeaten.connect(beatLevel)
	setValues()
'''
func setValues():
	for node in get_children():
		if node is Coin:
			maxScore += node.score
			maxCoins += node.coins
		
		if node is Sabertooth or node is Canon:
			maxScore += node.score
			
func beatLevel():
	LevelData.generate_level(LevelData.levelDic[levelName]['unlocks'])
	LevelData.levelDic[LevelData.levelDic[levelName]['unlocks']]['unlocked'] = true
	
	LevelData.updateLevel(levelName, GameManager.score, maxScore, GameManager.coins, maxCoins, GameManager.damageTaken, true)
