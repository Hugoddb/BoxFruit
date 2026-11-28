extends Control

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gym/gym.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _ready() -> void:
	$SettingsContainer.closed.connect(_on_settings_closed)

func _on_setting_button_pressed() -> void:
	$SettingsContainer.visible = true
	$VBoxContainer.visible = false

func _on_settings_closed() -> void:
	$VBoxContainer.visible = true
