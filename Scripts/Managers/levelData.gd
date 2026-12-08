extends Node

var levelDic: Dictionary = {
	'Level1':{
		'unlocked' : true,
		'score' : 0,
		'maxScore' : 0,
		'coins' : 0,
		'maxCoins' : 0,
		'damageTaken' : 0,
		'unlocks' : 'Level2',
		'beaten' : false
	}
}


# ProceduraL Generation of levels, this saves precious time of manually doing things.
func generate_level(level):
	if level not in levelDic:
		levelDic[level] = {
			'unlocked' : false,
			'score' : 0,
			'maxScore' : 0,
			'coins' : 0,
			'maxCoins' : 0,
			'damageTaken' : 0,
			'unlocks' : generate_LevelId(level),
			'beaten' : false
		}
		
func generate_LevelId(level):
	var levelId = ""
	for c in level:
		if c.is_valid_int():
			levelId += c
	levelId = int(levelId) + 1
	return 'Level' + str(levelId)
	
func updateLevel(level, score, maxScore, coins, maxCoins, damageTaken, beaten):
	levelDic[level]['score'] = score
	levelDic[level]['maxScore'] = maxScore
	levelDic[level]['coins'] = coins
	levelDic[level]['maxCoins'] = maxCoins
	levelDic[level]['damageTake'] = damageTaken
	levelDic[level]['beaten'] = beaten
	print(levelDic)
