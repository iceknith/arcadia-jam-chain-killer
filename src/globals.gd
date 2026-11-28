extends Node

signal restart
signal settingsToggle
signal gameEnd
signal sensitivity_change(new_value:float)
signal startBossIntro
signal startBossFight

@export var sensitivity = 75 :
	set(new_sensitivity):
		sensitivity_change.emit(new_sensitivity)
		sensitivity = new_sensitivity

var enemies_killed:int = 0
var damage_taken:float = 0
var death:float = 0
var time:float = 0

### Score Helper ###

class ScoreInstance:
	var name: String
	var damage_taken: int
	var death: int
	var time: int
	var enemies_killed: int
	
	func _init(name: String, damage_taken: int, death: int, time: int, enemies_killed : int) -> void:
		self.name = name
		self.damage_taken = damage_taken
		self.death = death
		self.time = time
		self.enemies_killed = enemies_killed

var scores: Array[ScoreInstance] = [
	ScoreInstance.new('O+', 0, 0, 80, 5),
	ScoreInstance.new('SSS', 10, 0, 90, 5),
	ScoreInstance.new('SSS', 10, 0, 90, 5),
	ScoreInstance.new('S', 10, 0, 180, 20),
	ScoreInstance.new('A', 50, 1, 300, 16),
	ScoreInstance.new('B', 200, 3, 480, 10),
	ScoreInstance.new('C', 500, 7, 660, 5),
	ScoreInstance.new('D', 1000, 15, 860, 0),
	ScoreInstance.new('E', 2000, 20, 1200, 0),
	ScoreInstance.new('F', -1, -1, -1, 0),
]


func score() -> int:
	for i in scores.size():
		if validate_score(scores[i]):
			return i
	return scores.size()

func validate_score(scoreInstance:ScoreInstance) -> bool:
	return (damage_taken < scoreInstance.damage_taken || scoreInstance.damage_taken < 0) &&\
		(death <= scoreInstance.death || scoreInstance.death < 0) &&\
		(time <= scoreInstance.time || scoreInstance.time < 0) &&\
		enemies_killed >= scoreInstance.enemies_killed

func _is_SSS_score() -> bool:
	return damage_taken < 10 && death <= 0 && time <= 90 && enemies_killed >= 5

func _is_S_score() -> bool:
	return damage_taken < 10 && death <= 0 && time <= 180 && enemies_killed >= 20

func _is_A_score() -> bool:
	return damage_taken < 50 && death <= 1 && time <= 300 && enemies_killed >= 16

func _is_B_score() -> bool:
	return damage_taken < 200 && death <= 3 && time <= 480 && enemies_killed >= 10

func _is_C_score() -> bool:
	return damage_taken < 500 && death <= 7 && time <= 660 && enemies_killed >= 5

func _is_D_score() -> bool:
	return damage_taken < 1000 && death <= 15 && time <= 860 && enemies_killed >= 0

func _is_E_score() -> bool:
	return damage_taken < 2000 && death <= 20 && time <= 1200 && enemies_killed >= 0
