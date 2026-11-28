extends PanelContainer

signal closed

@onready var volume_slider: HSlider = $VBoxContainer/VolumeRow/VolumeSlider

func _ready() -> void:
	volume_slider.value = db_to_linear(AudioServer.get_bus_volume_db(0))

func _on_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(0, linear_to_db(value))

func _on_back_button_pressed() -> void:
	visible = false
	closed.emit()
