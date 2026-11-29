extends MusicPlayer

@export var playlist: Dictionary[TimeManager.DayTime, PlaylistResource]
@export var current_track := 0

func _get_current_track() -> AudioStream:
	return playlist[TimeManager.time_of_day].tracks[current_track]
	
func _on_finish() -> void:
	if current_track >= playlist[TimeManager.time_of_day].tracks.size() - 1:
		current_track = 0
	else:
		current_track += 1
	print(current_track)

func _ready() -> void:
	super._ready()
	TimeManager.time_advance.connect(func(_time: TimeManager.DayTime): 
		current_track = 0
		next())
