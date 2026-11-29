extends Control

const BONUS_CHRONO = 30

var temps = 30.0
var fini = false
var musique = AudioStreamPlayer.new()

func _ready():
	musique.stream = load("res://assets/sounds/musique.wav")
	musique.volume_db = -20
	add_child(musique)
	musique.play()
	var infos = GameState.liste_boss[GameState.boss_actuel]
	temps = infos["temps"] + GameState.bonus_temps
	if GameState.chrono_active:
		temps = temps + BONUS_CHRONO
		GameState.chrono_active = false
	if GameState.trap_active:
		perdu("Il ne faut pas abuser", "de la potion magique")

func _process(delta):
	if fini == true:
		return
	temps = temps - delta
	$Label.text = str(int(temps)) + "s"
	if temps <= 0:
		perdu()

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gym/gym.tscn")

func perdu(titre = "Perdu...", sous_titre = "Tu es mort"):
	fini = true
	GameState.tout_perdre()
	await $Bandeau.afficher(titre, sous_titre, 3.0)
	await $Bandeau.afficher("Recommence", "Plus fort à présent", 2.5)
	get_tree().change_scene_to_file("res://scenes/menu/main_menu.tscn")

func gagne():
	fini = true
	if GameState.boss_actuel < GameState.liste_boss.size() - 1:
		GameState.boss_actuel = GameState.boss_actuel + 1
	await $Bandeau.afficher("Victoire !")
	get_tree().change_scene_to_file("res://scenes/gym/gym.tscn")
