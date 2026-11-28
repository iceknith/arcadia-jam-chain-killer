extends Control

func _ready() -> void:
	%SensitivitySlider.value = Globals.sensitivity
	%MusicSlider.value = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music"))
	%SFXSlider.value = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("SFX"))


func _on_sensitivity_changed(value: float) -> void:
	Globals.sensitivity = value

func _on_restart() -> void:
	Globals.restart.emit()

func _on_exit() -> void:
	get_tree().quit()

func _on_continue() -> void:
	Globals.settingsToggle.emit()

func _on_music_volume_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), value)

func _on_sfx_volume_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), value)
