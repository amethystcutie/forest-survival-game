extends Node

const DEFAULT_SETTINGS = preload("uid://bno6fghjnjhjg")

@export var graphics_profiles: Dictionary[String, GraphicsProfile] = {
	"High": preload("uid://drg0g8oafr5g1"),
	"Low": preload("uid://dhshvbkd3agvl")
}

var active_profile: SettingsProfile = DEFAULT_SETTINGS.duplicate(true)

signal update_settings

func _ready() -> void:
	if OS.has_feature("editor"): active_profile = preload("uid://cnla7giw1tq3i")
	update_settings.emit()
	
	update_settings.connect(on_update)
	
func on_update() -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), active_profile.game_volume)
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Music"), active_profile.music_volume)
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), active_profile.game_muted)
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), active_profile.music_muted)
