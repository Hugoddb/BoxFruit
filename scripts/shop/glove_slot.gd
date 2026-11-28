extends VBoxContainer

@export var glove: GloveData

@onready var icon_button: TextureButton = $IconHolder/Icon
@onready var status_label: Label = $Status

func _ready() -> void:
	icon_button.texture_normal = glove.icon
	icon_button.pressed.connect(_on_icon_pressed)
	GameState.glove_changed.connect(_on_glove_changed)
	icon_button.pivot_offset = Vector2(32, 32)
	refresh()

func _on_icon_pressed() -> void:
	GameState.buy_glove(glove)
	GameState.equip_glove(glove)

func _on_glove_changed(_new_glove: GloveData) -> void:
	refresh()

func refresh() -> void:
	if GameState.owns(glove):
		icon_button.modulate = Color.WHITE
		status_label.text = ""
	else:
		icon_button.modulate = Color.BLACK
		status_label.text = "$" + str(glove.price)
	if GameState.equipped_glove == glove:
		icon_button.scale = Vector2(1.5, 1.5)
	else:
		icon_button.scale = Vector2(1, 1)
