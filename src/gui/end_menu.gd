extends Control

@export var animation_duration:float = 1.0

var damage_taken:int = 0
var enemies_killed:int = 0
var deaths:int = 0
var time:float = 0

var scoreIndx: int = 0

func _ready() -> void:
	%NextGradeContainer.modulate = Color.TRANSPARENT
	set_score()
	animate()

func set_score() -> void:
	scoreIndx = Globals.score()
	
	%Score.text = Globals.scores[scoreIndx].name
	if scoreIndx != 0:
		var scoreInstance := Globals.scores[scoreIndx - 1]
		%NextScore.text = scoreInstance.name
		if (scoreInstance.damage_taken >= 0): %NextDamageTaken.text = str(scoreInstance.damage_taken)
		else: %NextDamageTaken.modulate = Color.TRANSPARENT
		if (scoreInstance.enemies_killed >= 0): %NextEnemiesKilled.text = str(scoreInstance.enemies_killed)
		else: %NextEnemiesKilled.modulate = Color.TRANSPARENT
		if (scoreInstance.death >= 0): %NextDeaths.text = str(scoreInstance.death)
		else: %NextDeaths.modulate = Color.TRANSPARENT
		if (scoreInstance.time >= 0): %NextTime.text = str(scoreInstance.time)
		else: %NextTime.modulate = Color.TRANSPARENT
	else:
		%NextGradeContainer.hide()

func animate() -> void:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	%Score.modulate = Color.TRANSPARENT
	%ButtonContainer.modulate = Color.TRANSPARENT
	
	if Globals.damage_taken > 0:
		tween.tween_property(self, 'damage_taken', Globals.damage_taken, animation_duration)
	if Globals.enemies_killed > 0:
		tween.tween_property(self, 'enemies_killed', Globals.enemies_killed, animation_duration)
	if Globals.death > 0:
		tween.tween_property(self, 'deaths', Globals.death, animation_duration)
	if Globals.time > 0:
		tween.tween_property(self, 'time', Globals.time, animation_duration)
	
	tween.tween_property(%Score, 'modulate', Color.WHITE, animation_duration * 2)
	tween.parallel().tween_property(%ButtonContainer, 'modulate', Color.WHITE, animation_duration * 2)
	tween.parallel().tween_property(%NextGradeContainer, 'modulate', Color(1, 1, 1, 0.9), animation_duration * 2)

func _process(delta: float) -> void:
	%DamageTaken.text = str(damage_taken)
	%EnemiesKilled.text = str(enemies_killed)
	%Deaths.text = str(deaths)
	%Time.text = str(int(time))

func _on_restart() -> void:
	Globals.restart.emit()

func _on_exit() -> void:
	get_tree().quit()
