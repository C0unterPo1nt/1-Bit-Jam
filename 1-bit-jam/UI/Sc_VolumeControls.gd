extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VolumeSliderVBox/MusicSlider.value = AudioServer.get_bus_volume_linear(
		AudioServer.get_bus_index("Music")
	)
	$VolumeSliderVBox/SfxSlider.value = AudioServer.get_bus_volume_linear(
		AudioServer.get_bus_index("SFX")
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_music_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		AudioServer.set_bus_volume_db(
			AudioServer.get_bus_index("Music"),
			linear_to_db($VolumeSliderVBox/MusicSlider.value),
		)
		#print(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music")))


func _on_sfx_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		AudioServer.set_bus_volume_db(
			AudioServer.get_bus_index("SFX"),
			linear_to_db($VolumeSliderVBox/SfxSlider.value),
		)
		#print(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("SFX")))
