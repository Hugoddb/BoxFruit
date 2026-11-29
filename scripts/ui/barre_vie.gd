extends Control

var largeur_max = 98.0

var couleur_haute = Color("00aa2b")
var couleur_moyenne = Color("fade37")
var couleur_basse = Color("c20101")

func mettre_nom(nom):
	$Nom.text = nom

func mettre_a_jour(vie, vie_max):
	var pourcentage = float(vie) / float(vie_max) * 100
	var couleur = couleur_haute
	if pourcentage <= 25:
		couleur = couleur_basse
	elif pourcentage <= 50:
		couleur = couleur_moyenne
	$Remplissage.size.x = round(largeur_max * pourcentage / 100)
	$Remplissage.color = couleur
	$Reflet.size.x = $Remplissage.size.x
	$Reflet.color = couleur.lightened(0.4)
	$Texte.text = "Vie " + str(vie)
