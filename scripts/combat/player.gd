extends Node2D

@export var degats = 10
@export var cible: Node2D

var frames = [0, 1, 2, 1, 0]
var frame_qui_tape = 2
var etape = 0
var chrono = 0.0
var attaque_en_cours = false
var sprite_mains_nues: Texture2D
var sons_coup = [preload("res://assets/sounds/coup_1.wav"), preload("res://assets/sounds/coup_2.wav")]
var son_coup = AudioStreamPlayer.new()

func _ready():
	add_child(son_coup)
	sprite_mains_nues = $Sprite2D.texture
	GameState.glove_changed.connect(changer_gant)
	changer_gant(GameState.equipped_glove)

func changer_gant(gant):
	if gant != null and gant.sprite != null:
		$Sprite2D.texture = gant.sprite
	else:
		$Sprite2D.texture = sprite_mains_nues

func _process(delta):
	if get_parent().get("fini") == true or not is_visible_in_tree():
		return

	if Input.is_action_just_pressed("punch"):
		if attaque_en_cours == false:
			attaque_en_cours = true
			etape = 0

	if attaque_en_cours == true:
		chrono = chrono + delta
		if chrono > 0.1:
			chrono = 0
			etape = etape + 1
			if etape >= frames.size():
				attaque_en_cours = false
				etape = 0
			$Sprite2D.frame = frames[etape]
			if frames[etape] == frame_qui_tape:
				son_coup.stream = sons_coup.pick_random()
				son_coup.play()
				cible.prendre_degats(calculer_degats())

func calculer_degats():
	return GameState.get_power(degats)
