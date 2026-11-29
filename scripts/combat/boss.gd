extends Node2D

var vie = 200
var vie_max = 200

func _ready():
	var infos = GameState.liste_boss[GameState.boss_actuel]
	vie_max = infos["vie"]
	vie = vie_max
	$Sprite2D.texture = load(infos["image"])
	$Sprite2D.hframes = infos["frames"]
	$Sprite2D.frame = 0
	$BarreVie.mettre_nom(infos["nom"])
	$BarreVie.mettre_a_jour(vie, vie_max)

func prendre_degats(nombre):
	if vie <= 0:
		return
	vie = vie - nombre
	if vie <= 0:
		vie = 0
	$BarreVie.mettre_a_jour(vie, vie_max)
	changer_image()
	if vie == 0:
		get_parent().gagne()

func changer_image():
	var pourcentage = float(vie) / float(vie_max) * 100
	var nombre_frames = $Sprite2D.hframes
	var taille_tranche = 100.0 / nombre_frames
	var frame = int((100 - pourcentage) / taille_tranche)
	if frame > nombre_frames - 1:
		frame = nombre_frames - 1
	$Sprite2D.frame = frame
