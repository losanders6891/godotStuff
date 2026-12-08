class_name BattleFuncs extends Node

static var battlestate = "playerturn"
static var attacktarget: int
static var playerturn: int #player turn is the position of the character in the "party" array, not in the turn order.
static var enemyturn: int #same logic as playerturn but enemy
static var currentturn
static var turnorder: Array

static func _enemy_turn() -> void:
	BattleGuiManager.attackOptionsVis = false
	BattleGuiManager.battleOptionsVis = false
	BattleGuiManager.invVis = false
	await Engine.get_main_loop().create_timer(1.0).timeout
	PartyStats.mainCharacterStats["Health"] -= EnemyStats.enemyOneStats["Damage"]
	BattleLogue.currentText = "it dealt " + str(EnemyStats.enemyOneStats["Damage"]) + " damage to you."
	BattleGuiManager.battleOptionsVis = true
	
		
static func _enemy_is_dead():
	if EnemyStats.enemies.size() == 0:
		print("enemy died")
		BattleGlobals.win()

static func _turn_order():
	var tOrder: Array
	tOrder.append_array(PartyStats.party)
	tOrder.append_array(EnemyStats.enemies)
	tOrder.sort_custom(tOrderSort)
	turnorder = tOrder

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
			
static func _player_turn():
		pass

static func _next_turn():
	if (currentturn + 1) != turnorder.size():
		currentturn += 1
	else:
		currentturn = 0
	
