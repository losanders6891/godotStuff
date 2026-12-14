class_name BattleFuncs extends Node

static var battlestate = "playerturn"
static var attacktarget = -1
static var playerturn: int #player turn is the position of the character in the "party" array, not in the turn order.
static var enemyturn: int #same logic as playerturn but enemy
static var currentturn = 0
static var turnorder: Array
static var playertarget: int

static func _start_battle():
	BattleFuncs._turn_order()
	battlestate = "battlestart"
	var tempvar = "You have encountered "
	for i in range(EnemyStats.enemies.size()):
		if i < EnemyStats.enemies.size() - 1:
			tempvar = tempvar + (EnemyStats.enemies[i].name + ", ")
		else:
			tempvar = tempvar + (EnemyStats.enemies[i].name + ".")
	BattleLogue.currentText = tempvar
	currentturn = 0

static func _enemy_turn() -> void:
	battlestate = "enemyturn"
	BattleGuiManager.attackOptionsVis = false
	BattleGuiManager.battleOptionsVis = false
	BattleGuiManager.invVis = false
	playertarget = randi_range(0, PartyStats.party.size() - 1);
	while PartyStats.party[playertarget].currentHP <= 0:
		playertarget = randi_range(0, PartyStats.party.size());
	BattleLogue.currentText = EnemyStats.enemies[enemyturn]["name"] + " attacks!"
	await Engine.get_main_loop().create_timer(0.5).timeout
	PartyStats.party[playertarget].currentHP-= EnemyStats.enemies[enemyturn]["attack"]
	BattleLogue.currentText = "it dealt " + str(EnemyStats.enemies[enemyturn]["attack"]) + " damage to " + PartyStats.party[playertarget].charName + "."
	_next_turn()
	
	
static func _enemy_is_dead():
	for i in range(EnemyStats.enemies.size()):
		if EnemyStats.enemies[i]["health"] <= 0:
			await Engine.get_main_loop().create_timer(0.5).timeout
			BattleLogue.currentText = EnemyStats.enemies[enemyturn]["name"] + " was defeated!"
			await Engine.get_main_loop().create_timer(0.5).timeout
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
		battlestate = "playerturn"
		BattleGuiManager.battleOptionsVis = true
		BattleGuiManager.attackOptionsVis = false
		BattleLogue.currentText = PartyStats.party[playerturn].charName + "'s turn."
		

static func _next_turn():
	if (currentturn + 1) != turnorder.size():
		currentturn += 1
	else:
		currentturn = 0
	await Engine.get_main_loop().create_timer(1.0).timeout
	if turnorder[currentturn] is PartyMember:
		playerturn = PartyStats.party.find(turnorder[currentturn])
		_player_turn()
	else:
		enemyturn = EnemyStats.enemies.find(turnorder[currentturn])
		_enemy_turn()
	
