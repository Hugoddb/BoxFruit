extends Node

signal new_money(valeur: int)
var money: int = 0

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
