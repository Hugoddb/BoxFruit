extends Node2D

var liste_sacs = [
	{"nom": "Banane", "image": "res://assets/Banana_boss.png"},
	{"nom": "Cerise", "image": "res://assets/cerise_punch.png"},
]
var recompense_sac = 100
var vie = 2000
var vie_max = 2000

func _ready():
	charger_sac()

func charger_sac():
	var infos = liste_sacs[GameState.sac_actuel % liste_sacs.size()]
	vie_max = calculer_vie(GameState.sac_actuel)
	if GameState.vie_sac == -1:
		GameState.vie_sac = vie_max
	vie = GameState.vie_sac
	$Sprite2D.texture = load(infos["image"])
	$Sprite2D.hframes = 4
	changer_image()
	$BarreVie.mettre_nom(infos["nom"])
	$BarreVie.mettre_a_jour(vie, vie_max)

func calculer_vie(numero_sac):
	if numero_sac == 0:
		return 2000
	return numero_sac * 10000

func prendre_degats(nombre):
	if vie <= 0:
		return
	GameState.add_money(GameState.argent_par_coup)
	vie = vie - nombre
	if vie <= 0:
		vie = 0
	GameState.vie_sac = vie
	$BarreVie.mettre_a_jour(vie, vie_max)
	changer_image()
	if vie == 0:
		sac_casse()

func changer_image():
	var pourcentage = float(vie) / float(vie_max) * 100
	if pourcentage > 75:
		$Sprite2D.frame = 0
	elif pourcentage > 50:
		$Sprite2D.frame = 1
	elif pourcentage > 25:
		$Sprite2D.frame = 2
	else:
		$Sprite2D.frame = 3

func sac_casse():
	GameState.add_money(recompense_sac)
	GameState.argent_par_coup = GameState.argent_par_coup + 1
	if GameState.sac_actuel == 1:
		get_parent().get_parent().get_node("Bandeau").afficher("Tu es prêt", "à affronter ton destin", 3.0)
	GameState.sac_actuel = GameState.sac_actuel + 1
	GameState.vie_sac = -1
	GameState.training_actif = false
	await get_tree().create_timer(0.5).timeout
	get_parent().visible = false
	charger_sac()
