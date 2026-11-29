extends CanvasLayer
var options_is_open := false

func _ready() -> void:
	hide()
	
	$Control/Panel/MarginContainer/VBoxContainer/ResumeButton.pressed.connect(
		unpause)
	$Control/Panel/MarginContainer/VBoxContainer/OptionsButton.pressed.connect(func():
		$AnimationPlayer.play("options_open")
		options_is_open = true)
	$Control/Panel/MarginContainer/VBoxContainer/MainMenuButton.pressed.connect(func():
		unpause()
		SceneManager.change_scene("res://scenes/ui/main_menu.tscn"))
	
	GameSettings.update_settings.connect(func():
		$Control/Panel/MarginContainer/VBoxContainer/QuitButton.visible = GameSettings.active_profile.debug_mode)
	$Control/Panel/MarginContainer/VBoxContainer/QuitButton.visible = GameSettings.active_profile.debug_mode
		
	$Control/Panel/MarginContainer/VBoxContainer/QuitButton.pressed.connect(
		get_tree().quit)
		
	$OptionsMenu/MarginContainer/VBoxContainer/Header/BackButton.pressed.connect(func():
		$AnimationPlayer.play("options_close")
		options_is_open = false)

func pause() -> void:
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Global.pause.emit()
	Global.paused = true
	show()
	
func unpause() -> void:
	get_tree().paused = false
	Global.unpause.emit()
	Global.paused = false
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if Global.paused:
			if options_is_open:
				options_is_open = false
				$AnimationPlayer.play("options_close")
			else:
				unpause()
		else:
			pause()
