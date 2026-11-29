extends Node

signal new_money(valeur: int)
signal glove_changed(glove: GloveData)
signal power_changed

const BARE_HANDS_POWER :int = 1
var money: int = 0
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

func get_power(base: int = BARE_HANDS_POWER) -> int:
	var power :int = base + bonus_degats + damage_level
	return roundi(power * (1.0 + potion_level * 0.1))


var items = []
var bonus_degats = 0
var bonus_temps = 0
var cosmetiques = []

var liste_boss = [
	{"nom": "Boss", "image": "res://assets/tomato boss.png", "frames": 8, "vie": 10000, "temps": 30},
]
var boss_actuel = 0

var training_actif = false
var sac_actuel = 0
var argent_par_coup = 1
var vie_sac = -1

var premiere_visite_gym = true


func tout_perdre():
	money = 0
	new_money.emit(money)
	items = []
	bonus_degats = 0
	bonus_temps = 0
	cosmetiques = []
	argent_par_coup = 1
	sac_actuel = 0
	vie_sac = -1
	training_actif = false
	damage_level = 0
	potion_level = 0
	chrono_active = false
	trap_active = false
	owned_gloves = []
	equipped_glove = null
	boss_actuel = 0
	premiere_visite_gym = true
	glove_changed.emit(null)
	power_changed.emit()
