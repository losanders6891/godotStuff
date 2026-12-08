class_name AttackButton extends Button
@export var attack: String


func _ready() -> void:
	pressed.connect(_basic_attack)


func _basic_attack():
	#TODO: incorporate the enemy targetting system
	#also make attack damage correlate with what party member is attacking
	BattleFuncs.battlestate = "targetting"
	BattleLogue.currentText = "Click on the enemy thou wishes to attack."
	await(BattleFuncs.attacktarget > -1)
	EnemyStats.enemies[BattleFuncs.attacktarget]["health"] -= PartyStats.party[BattleFuncs.playerturn].attack
	BattleLogue.currentText = str(PartyStats.party[BattleFuncs.playerturn].charName) + " dealt " + str(PartyStats.party[BattleFuncs.playerturn].attack) + " damage."
	BattleFuncs._enemy_is_dead();
	BattleFuncs._next_turn();
			
