extends Control

func _process(_delta: float) -> void:
	$Panel/VBoxContainer/FPS.text = "FPS: " + str(int(Engine.get_frames_per_second()))
	var pos := Global.player.global_position
	$Panel/VBoxContainer/Coordinates.text = "Coordinates: %.1f, %.1f, %.1f" % [pos.x, pos.y, pos.z]
