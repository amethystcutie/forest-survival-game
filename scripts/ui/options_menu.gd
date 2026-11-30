extends Control

@export var time_speed_curve: Curve

func _ready() -> void:
	# Sound
	%GameVolume/HSlider.value_changed.connect(set_game_volume)
	%MusicVolume/HSlider.value_changed.connect(set_music_volume)
	%GameVolume/MuteButton.toggled.connect(func(toggled_on: bool):
		GameSettings.active_profile.game_muted = toggled_on
		update_settings())
	%MusicVolume/MuteButton.toggled.connect(func(toggled_on: bool):
		GameSettings.active_profile.music_muted = toggled_on
		update_settings())
	
	
	# Interface
	
	%LegibleFont/CheckButton.toggled.connect(func(toggled_on: bool):
		GameSettings.active_profile.legible_font = toggled_on
		update_settings())
	
	# Graphics
	%GraphicsProfile/OptionButton.item_selected.connect(switch_graphics)
	%GlobalIllumination/CheckButton.toggled.connect(func(toggled_on: bool):
		GameSettings.active_profile.graphics.sdfgi = toggled_on
		update_settings())
	%VolumetricFog/CheckButton.toggled.connect(func(toggled_on: bool):
		GameSettings.active_profile.graphics.volumetric_fog = toggled_on
		update_settings())
	
	# Debug
	%EnableDebug/CheckButton.toggled.connect(func(toggled_on: bool):
		%DebugContainer.visible = toggled_on
		GameSettings.active_profile.debug_mode = toggled_on
		update_settings())
	%TimeScale/HSlider.value_changed.connect(set_time_scale)
	
	load_settings()
	
# Sound
func set_game_volume(percent: float) -> void:
	var volume := percent / 100.0
	%GameVolume/ValueLabel.text = "%d%%" % percent
	GameSettings.active_profile.game_volume = volume
	update_settings()
	
func set_music_volume(percent: float) -> void:
	var volume := percent / 100.0
	%MusicVolume/ValueLabel.text = "%d%%" % percent
	GameSettings.active_profile.music_volume = volume
	update_settings()

# Interface

# Graphics
func switch_graphics(idx: int):
	var profile: String = %GraphicsProfile/OptionButton.get_item_text(idx)
	GameSettings.active_profile.graphics = GameSettings.graphics_profiles[profile]
	update_settings()
	%GlobalIllumination/CheckButton.button_pressed = GameSettings.active_profile.graphics.sdfgi
	%VolumetricFog/CheckButton.button_pressed = GameSettings.active_profile.graphics.volumetric_fog

# Debug
func set_time_scale(value: float) -> void:
	var time_scale := time_speed_curve.sample(value)
	GameSettings.active_profile.debug_settings.time_scale = time_scale
	match time_scale:
		0.0: %TimeScale/ValueLabel.text = "Frozen"
		1.0: %TimeScale/ValueLabel.text = "Normal"
		_: %TimeScale/ValueLabel.text = "%sx" % String.num(time_scale, 2).trim_suffix(".0")
	update_settings()

func update_settings() -> void: GameSettings.update_settings.emit()

func load_settings() -> void:
	%GameVolume/HSlider.value = GameSettings.active_profile.game_volume * 100.0
	%MusicVolume/HSlider.value = GameSettings.active_profile.music_volume * 100.0
	
	%LegibleFont/CheckButton.button_pressed = GameSettings.active_profile.legible_font
	
	for profile in GameSettings.graphics_profiles:
		%GraphicsProfile/OptionButton.add_item(profile)
		
	%GlobalIllumination/CheckButton.button_pressed = GameSettings.active_profile.graphics.sdfgi
	%VolumetricFog/CheckButton.button_pressed = GameSettings.active_profile.graphics.volumetric_fog
	
	%EnableDebug/CheckButton.button_pressed = GameSettings.active_profile.debug_mode
