extends CanvasLayer

func _ready():
	visible = false

func afficher(titre, sous_titre = "", duree = 2.0):
	$Bande/Lignes/Titre.text = titre
	$Bande/Lignes/SousTitre.text = sous_titre
	$Bande/Lignes/SousTitre.visible = sous_titre != ""
	visible = true
	await get_tree().create_timer(duree).timeout
	visible = false
