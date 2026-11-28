extends Node2D



func _on_training_zone_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gym/gym.tscn")
	

func _on_ring_zone_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/fight/fight.tscn")


func _on_shop_zone_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop/shop.tscn")



func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu/main_menu.tscn")


func _ready() -> void:
	GameState.add_money(10)
