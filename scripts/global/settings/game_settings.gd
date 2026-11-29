extends Node

const DEFAULT_SETTINGS = preload("uid://bno6fghjnjhjg")

var active_profile: SettingsProfile = DEFAULT_SETTINGS.duplicate(true)

signal update_settings

func _ready() -> void:
	update_settings.emit()
