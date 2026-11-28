extends CanvasLayer

@onready var money_label: Label = $MoneyBox/MoneyLabel

func _ready() -> void:
	money_label.text = str(GameState.money)
	GameState.new_money.connect(_on_money_changed)

func _on_money_changed(value: int) -> void:
	money_label.text = "$" + str(value)
