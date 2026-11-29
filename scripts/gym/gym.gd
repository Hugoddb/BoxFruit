extends Node2D


func _ready():
	$Training.visible = GameState.training_actif
	if GameState.premiere_visite_gym == true:
		GameState.premiere_visite_gym = false
		$Bandeau.afficher("Bienvenue à la salle", "Pense à t'entraîner pour devenir plus fort", 3.0)

func _on_training_zone_pressed() -> void:
	$Training.visible = not $Training.visible
	GameState.training_actif = $Training.visible

func _on_ring_zone_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/fight/fight.tscn")


func _on_shop_zone_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop/shop.tscn")



func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu/main_menu.tscn")
