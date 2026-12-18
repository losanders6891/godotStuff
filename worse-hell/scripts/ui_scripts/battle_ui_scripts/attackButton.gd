class_name AttackButton extends Button
@export var attack: String
signal stupidsignalihategodot

func _ready() -> void:
	pressed.connect(_basic_attack)

func _process(_delta: float) -> void:
	if BattleFuncs.attacktarget >= 0:
		stupidsignalihategodot.emit()
	 

func _basic_attack():
	#TODO: incorporate the enemy targetting system
	#also make attack damage correlate with what party member is attacking
	BattleGuiManager.attackOptionsVis = false
	BattleGuiManager.battleOptionsVis = false
	BattleFuncs.battlestate = "targetting"
	BattleLogue.currentText = "Click on the enemy thou wishes to attack."
	BattleFuncs.attacktarget = -1
	await(stupidsignalihategodot)
	BattleFuncs.attacktarget = -1
	BattleFuncs.battlestate = "dialogue"
	EnemyStats.enemies[BattleFuncs.attacktarget].hp -= PartyStats.party[BattleFuncs.playerturn].attack
	BattleLogue.currentText = PartyStats.party[BattleFuncs.playerturn].charName + " dealt " + str(PartyStats.party[BattleFuncs.playerturn].attack) + " damage to the " + EnemyStats.enemies[BattleFuncs.attacktarget].ename
	BattleFuncs._enemy_is_dead();
	BattleFuncs._next_turn();
			
