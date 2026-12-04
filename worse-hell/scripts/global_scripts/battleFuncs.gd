class_name BattleFuncs extends Node

static var battlestate = "playerturn"
static var attacktarget: int
static var playerturn: int #player turn is the position of the character in the "party" array, not in the turn order.

static func _enemy_turn() -> void:
	BattleGuiManager.attackOptionsVis = false
	BattleGuiManager.battleOptionsVis = false
	BattleGuiManager.invVis = false
	await Engine.get_main_loop().create_timer(1.0).timeout
	PartyStats.mainCharacterStats["Health"] -= EnemyStats.enemyOneStats["Damage"]
	BattleLogue.currentText = "it dealt " + str(EnemyStats.enemyOneStats["Damage"]) + " damage to you."
	BattleGuiManager.battleOptionsVis = true
	
		
static func _is_dead():
	if EnemyStats.enemyOneStats["Health"] <= 0 :
		print("enemy died")
		BattleGlobals.win()
	elif PartyStats.mainCharacterStats["Health"] <= 0:
			print("player died")
			BattleGlobals.lose()

static func _turn_order() -> Array:
	var tOrder: Array
	tOrder.append_array(PartyStats.party)
	tOrder.append_array(EnemyStats.enemies)
	tOrder.sort_custom(tOrderSort)
	return tOrder
	
static func tOrderSort (a, b):
	if a is PartyMember:
		if b is PartyMember:
			return a.speed > b.speed
		else:
			return a.speed > b["speed"]
	else:
		if b is PartyMember:
			return a["speed"] > b.speed
		else:
			return a["speed"] > b["speed"]
