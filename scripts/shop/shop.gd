extends Control

@onready var protein_label: Label = $proteinSlot/iconHolder/TextureButton/Label
@onready var potion_label: Label = $potionSlot/iconHolder/TextureButton/Label
@onready var chrono_label: Label = $chronoSlot/iconHolder/TextureButton/Label
@onready var trap_label: Label = $trapSlot/iconHolder/TextureButton/Label
@onready var power_label: Label = $Label

const PROTEIN_PRICE : int = 50
const POTION_PRICE : int = 100
const CHRONO_PRICE : int= 500
const TRAP_PRICE : int = 10000

func _ready() -> void:
	$proteinSlot/iconHolder/TextureButton.pressed.connect(_on_protein_pressed)
	$potionSlot/iconHolder/TextureButton.pressed.connect(_on_potion_pressed)
	$chronoSlot/iconHolder/TextureButton.pressed.connect(_on_chrono_pressed)
	$trapSlot/iconHolder/TextureButton.pressed.connect(_on_trap_pressed)
	GameState.glove_changed.connect(_on_glove_changed)
	refresh()

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gym/gym.tscn")

func _on_glove_changed(_glove: GloveData) -> void:
	refresh()

func _on_protein_pressed() -> void:
	var price : int = PROTEIN_PRICE * (GameState.damage_level + 1)

	if GameState.spend_money(price):
		GameState.damage_level += 1
		GameState.power_changed.emit()
		refresh()

func _on_potion_pressed() -> void:
	var price : int= POTION_PRICE * (GameState.potion_level+ 1)

	if GameState.spend_money(price):
		GameState.potion_level += 1
		GameState.power_changed.emit()
		refresh()

func _on_chrono_pressed() -> void:
	if GameState.chrono_active:
		return
	if GameState.spend_money(CHRONO_PRICE):
		GameState.chrono_active = true
		refresh()

func _on_trap_pressed() -> void:
	if GameState.trap_active:
		return
	if GameState.spend_money(TRAP_PRICE):
		GameState.trap_active = true
		refresh()

func refresh() -> void:
	var next_protein : int = GameState.damage_level + 1
	protein_label.text = "+" + str(next_protein) + " $"+ str(PROTEIN_PRICE * next_protein) + "\n Protein"
	var next_potion : int= GameState.potion_level + 1
	potion_label.text = "+" + str(next_potion * 10) + "% $" + str(POTION_PRICE * next_potion)+ "\n Potion"

	if GameState.chrono_active:
		chrono_label.text = "READY"
	else:
		chrono_label.text = "$" + str(CHRONO_PRICE) + "\n Chrono"
	if GameState.trap_active:
		trap_label.text = "READY"
	else:
		trap_label.text =  "$" + str(TRAP_PRICE) + "\n ????"
