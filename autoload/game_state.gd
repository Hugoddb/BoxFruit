extends Node

signal new_money(valeur: int)
signal glove_changed(glove: GloveData)
signal power_changed

const BARE_HANDS_POWER :int = 1
var money: int = 4000
var equipped_glove: GloveData = null
var owned_gloves: Array[GloveData] = []
var damage_level : int = 0
var potion_level : int = 0
var chrono_active : bool = false
var trap_active :bool = false

#Espace sous
func add_money(amount: int) -> void:
	money += amount
	new_money.emit(money)
	
func spend_money(amount: int) -> bool:
	if amount < 0:
		return false
	if amount > money:
		return false
	money -= amount
	new_money.emit(money)
	return true

#Espace gants
func owns(glove: GloveData) -> bool:
	if glove in owned_gloves:
		return true
	return false

func buy_glove(glove: GloveData) -> bool:
	if owns(glove):
		return false
	if money < glove.price:
		return false
	spend_money(glove.price)
	owned_gloves.append(glove)
	equip_glove(glove)
	return true

func equip_glove(glove: GloveData) -> void:
	if not owns(glove):
		return
	equipped_glove = glove
	glove_changed.emit(glove)
	power_changed.emit()
	
func get_power() -> int:
	var power :int = BARE_HANDS_POWER
	
	if equipped_glove != null:
		power = equipped_glove.power
	power += damage_level
	power = int(power * (1.0 + potion_level * 0.1))
	return power
