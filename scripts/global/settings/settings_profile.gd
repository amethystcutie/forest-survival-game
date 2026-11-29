class_name SettingsProfile
extends Resource

@export var game_muted := false
@export_range(0.0, 1.0, 0.1) var game_volume := 1.0
@export var music_muted := false
@export_range(0.0, 1.0, 0.1) var music_volume := 1.0

@export var language := TextUtil.Locale.ENGLISH
@export var legible_font := false

@export var graphics: GraphicsProfile

@export var debug_mode := false
@export var debug_settings: DebugSettings
