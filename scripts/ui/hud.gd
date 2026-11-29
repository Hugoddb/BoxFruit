extends CanvasLayer

@onready var money_label: Label = $PanelContainer/MoneyBox/MoneyLabel
@onready var power_label: Label = $PanelContainer/MoneyBox/powerLabel

func _ready() -> void:
	_on_money_changed(GameState.money)
	_on_power_changed()
	GameState.new_money.connect(_on_money_changed)
	GameState.power_changed.connect(_on_power_changed)

func _on_money_changed(value: int) -> void:
	money_label.text = "$" + str(value)

func _on_power_changed() -> void:
	power_label.text = "PWR " + str(GameState.get_power())
